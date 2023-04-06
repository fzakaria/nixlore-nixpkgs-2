From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrok: init at 0.3.4
Date: Thu, 06 Apr 2023 13:56:11 +0000
Message-ID: <221863.rc1159838171@nixpkgs.nixlore.dev>
In-Reply-To: <221863.rc1159127387@nixpkgs.nixlore.dev>
References: <221863@nixpkgs.nixlore.dev> <221863.rc1159127387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221863#discussion_r1159838171
X-GitHub-Login: SuperSandro2000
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

It should be in https://github.com/NixOS/nixpkgs/tree/master/doc/contributing
