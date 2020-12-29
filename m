From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: init at unstable-2020-12-28
Date: Tue, 29 Dec 2020 15:52:43 +0000
Message-ID: <107878.rc549754798@nixpkgs.nixlore.dev>
In-Reply-To: <107878.patch.9a7a6d99fa91@nixpkgs.nixlore.dev>
References: <107878@nixpkgs.nixlore.dev> <107878.patch.9a7a6d99fa91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107878#discussion_r549754798
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/duckstation/default.nix b/pkgs/misc/emulators/duckstation/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, mkDerivation, fetchFromGitHub, fetchpatch, cmake, pkgconfig, SDL2, qtbase
> +, wrapQtAppsHook, qttools, ninja, git, gtk3, glib }:
> +mkDerivation rec {
> +  pname = "duckstation";
> +  version = "unstable-2020-12-28";

The updated commit is from 2020-12-29 (please also change the commit message)

```suggestion
  version = "unstable-2020-12-29";
```
