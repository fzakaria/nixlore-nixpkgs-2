From: "ursi" <ursi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z & nixos/programs.z: init at 1622481819
Date: Sat, 30 Oct 2021 23:50:47 +0000
Message-ID: <143756.rc739734187@nixpkgs.nixlore.dev>
In-Reply-To: <143756.rc739732021@nixpkgs.nixlore.dev>
References: <143756@nixpkgs.nixlore.dev> <143756.rc739732021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143756#discussion_r739734187
X-GitHub-Login: ursi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/z/default.nix b/pkgs/tools/misc/z/default.nix
> @@ -0,0 +1,45 @@
> +{ fetchFromGitHub, lib, stdenv }:
> +  stdenv.mkDerivation
> +    { pname = "z";
> +      version = "1622481819";

the 1.9 tag is from 2015, there have been updates since then, and there doesn't appear to be any attempt to version them.
