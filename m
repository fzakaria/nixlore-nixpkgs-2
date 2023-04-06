From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrok: init at 0.3.4
Date: Thu, 06 Apr 2023 07:49:33 +0000
Message-ID: <221863.rc1159412879@nixpkgs.nixlore.dev>
In-Reply-To: <221863.rc1159127387@nixpkgs.nixlore.dev>
References: <221863@nixpkgs.nixlore.dev> <221863.rc1159127387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221863#discussion_r1159412879
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zrok-bin/default.nix b/pkgs/tools/networking/zrok-bin/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, lib, fetchzip, patchelf }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "zrok-bin";
> +  version = "0.3.4";
> +
> +  meta = {

I checked both https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md and the manual https://nixos.org/nixpkgs/manual/#chap-submitting-changes and I don't find that requirement.
I saw it in another package and also thought it was odd.
In any case I moved it down.
