From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remnote: init at 1.7.6
Date: Tue, 03 May 2022 07:33:50 +0000
Message-ID: <170711.rc863534471@nixpkgs.nixlore.dev>
In-Reply-To: <170711.patch.d6881554a47b@nixpkgs.nixlore.dev>
References: <170711@nixpkgs.nixlore.dev> <170711.patch.d6881554a47b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170711#discussion_r863534471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remnote/default.nix b/pkgs/applications/misc/remnote/default.nix
> @@ -0,0 +1,19 @@
> +{ lib, fetchurl, appimageTools }:
> +
> +appimageTools.wrapType2 rec {
> +  name = "remnote";
> +  version = "1.7.6";

This must be pname.
