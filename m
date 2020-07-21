From: "PanAeon" <PanAeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noisetorch: init at 0.5.1-beta
Date: Tue, 21 Jul 2020 03:04:01 +0000
Message-ID: <93480.rc457807994@nixpkgs.nixlore.dev>
In-Reply-To: <93480.rc457491249@nixpkgs.nixlore.dev>
References: <93480@nixpkgs.nixlore.dev> <93480.rc457491249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93480#discussion_r457807994
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/noisetorch/default.nix b/pkgs/applications/audio/noisetorch/default.nix
> @@ -0,0 +1,48 @@
> +{ stdenv, cmake, buildGoModule, fetchgit }:
> +
> +buildGoModule rec {
> +  name = "NoiseTorch-${version}";
> +  version = "0.5.1-beta";
> +  rev = "37b35ce1eed438adee42e50d0cc0ddf48375846e";

done. Also moved plugin into a separate package.
