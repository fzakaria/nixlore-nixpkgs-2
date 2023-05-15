From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tideways-daemon: init at 1.8.28
Date: Mon, 15 May 2023 20:04:50 +0000
Message-ID: <232079.rc1194309471@nixpkgs.nixlore.dev>
In-Reply-To: <232079.patch.7d426a54a109@nixpkgs.nixlore.dev>
References: <232079@nixpkgs.nixlore.dev> <232079.patch.7d426a54a109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232079#discussion_r1194309471
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/tideways/daemon.nix b/pkgs/development/tools/misc/tideways/daemon.nix
> @@ -0,0 +1,47 @@
> +{ stdenvNoCC
> +, lib
> +, fetchurl
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

Do you think it would be possible implement the [finalAttrs pattern](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes)  and remove the `rec` keyword ?
