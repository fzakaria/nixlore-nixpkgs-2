From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flutter/dart: remove non-stable versions and bump
Date: Mon, 25 Jan 2021 12:38:49 +0000
Message-ID: <109477.rc563692162@nixpkgs.nixlore.dev>
In-Reply-To: <109477.rc558585154@nixpkgs.nixlore.dev>
References: <109477@nixpkgs.nixlore.dev> <109477.rc558585154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109477#discussion_r563692162
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dart/default.nix b/pkgs/development/interpreters/dart/default.nix
> @@ -1,87 +1,34 @@
> [...]
> -
> -  sources = let
> -
> +{ stdenv
> +, fetchurl
> +, unzip
> +, version ? "2.10.4"
> +, sources ?

Is it valid to do ``?`` with null or false or empty string?
