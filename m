From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maui-shell: init at 0.5.6
Date: Sat, 17 Dec 2022 10:14:43 +0000
Message-ID: <205800.rc1051379790@nixpkgs.nixlore.dev>
In-Reply-To: <205800.patch.7201151ad305@nixpkgs.nixlore.dev>
References: <205800@nixpkgs.nixlore.dev> <205800.patch.7201151ad305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205800#discussion_r1051379790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cask-server/default.nix b/pkgs/applications/misc/cask-server/default.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, pkgs
> +, mkDerivation
> +, fetchFromGitHub
> +, cmake
> +, extra-cmake-modules }:

```suggestion
, extra-cmake-modules
}:
```
