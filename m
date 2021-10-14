From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnping: init at 2021-04-04
Date: Thu, 14 Oct 2021 18:25:55 +0000
Message-ID: <135026.rc729236841@nixpkgs.nixlore.dev>
In-Reply-To: <135026.rc729061800@nixpkgs.nixlore.dev>
References: <135026@nixpkgs.nixlore.dev> <135026.rc729061800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135026#discussion_r729236841
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/cnping/default.nix b/pkgs/tools/networking/cnping/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenv, fetchFromGitHub, libglvnd, xorg }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "cnping";
> +  version = "2021-04-04";

It looks like in reality there is a [mix](https://i.ckie.dev/4zoyrf2.txt) but I'll correct it into the majority format.
