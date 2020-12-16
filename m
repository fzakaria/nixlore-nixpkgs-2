From: "HectorAE" <HectorAE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickfix: init at 1.15.1
Date: Wed, 16 Dec 2020 21:37:49 +0000
Message-ID: <105843.rc544640959@nixpkgs.nixlore.dev>
In-Reply-To: <105843.rc535841857@nixpkgs.nixlore.dev>
References: <105843@nixpkgs.nixlore.dev> <105843.rc535841857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105843#discussion_r544640959
X-GitHub-Login: HectorAE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quickfix/default.nix b/pkgs/development/libraries/quickfix/default.nix
> @@ -0,0 +1,54 @@
> +{ stdenv, fetchFromGitHub, autoconf, automake, libtool }:
> +
> +let
> +  name = "quickfix";

Acted on your suggestion to use a direct definition, and dropped the `let` bindings altogether.
