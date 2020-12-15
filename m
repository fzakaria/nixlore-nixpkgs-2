From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: wrapper updating an addon perserves addon settings
Date: Tue, 15 Dec 2020 20:01:06 +0000
Message-ID: <106000.rc543647658@nixpkgs.nixlore.dev>
In-Reply-To: <106000.patch.1c8c134972b6@nixpkgs.nixlore.dev>
References: <106000@nixpkgs.nixlore.dev> <106000.patch.1c8c134972b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106000#discussion_r543647658
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchfirefoxaddon/default.nix b/pkgs/build-support/fetchfirefoxaddon/default.nix
> @@ -1,16 +1,22 @@
>  {stdenv, lib, coreutils, unzip, jq, zip, fetchurl,writeScript,  ...}:
> -{ name
> +let
> +
> +in

why?
