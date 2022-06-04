From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vvvvvv: init at 2.3.6
Date: Sat, 04 Jun 2022 10:34:35 +0000
Message-ID: <176140.rc889514962@nixpkgs.nixlore.dev>
In-Reply-To: <176140.patch.2fd3e6928e18@nixpkgs.nixlore.dev>
References: <176140@nixpkgs.nixlore.dev> <176140.patch.2fd3e6928e18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176140#discussion_r889514962
X-GitHub-Login: OPNA2608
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

```suggestion
, pkg-config
```
