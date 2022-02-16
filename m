From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oil-buku: init at 0.3.2
Date: Wed, 16 Feb 2022 00:56:06 +0000
Message-ID: <160192.rc807443822@nixpkgs.nixlore.dev>
In-Reply-To: <160192.patch.d3f07498cd42@nixpkgs.nixlore.dev>
References: <160192@nixpkgs.nixlore.dev> <160192.patch.d3f07498cd42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160192#discussion_r807443822
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/oil/default.nix b/pkgs/applications/misc/oil/default.nix
> @@ -0,0 +1,50 @@
> +{ stdenv, lib, fetchurl, jq, peco, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "oil-buku";
> +  version = "0.3.2";
> +
> +  src = fetchurl {

Could we use `fetchFromGitHub` here?
