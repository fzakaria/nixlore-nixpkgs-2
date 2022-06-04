From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vvvvvv: init at 2.3.6
Date: Sat, 04 Jun 2022 10:41:52 +0000
Message-ID: <176140.rc889515661@nixpkgs.nixlore.dev>
In-Reply-To: <176140.rc889514962@nixpkgs.nixlore.dev>
References: <176140@nixpkgs.nixlore.dev> <176140.rc889514962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176140#discussion_r889515661
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vvvvvv/default.nix b/pkgs/games/vvvvvv/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +, lib
> +, fetchFromGitHub
> +, fetchurl
> +, cmake
> +, makeWrapper
> +, copyDesktopItems
> +, makeDesktopItem
> +, pkgconfig

`pkg-config` isn't actually needed at all, but I messed up with Git and accidentally put it back without noticing (sorry for the mistake).
