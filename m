From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pegasus-frontend: init at 0-unstable-2023-05-22
Date: Thu, 22 Jun 2023 14:19:06 +0000
Message-ID: <238453.rc1238602422@nixpkgs.nixlore.dev>
In-Reply-To: <238453.patch.356e05651ad2@nixpkgs.nixlore.dev>
References: <238453@nixpkgs.nixlore.dev> <238453.patch.356e05651ad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238453#discussion_r1238602422
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/pegasus-frontend/default.nix b/pkgs/games/pegasus-frontend/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  buildInputs = [
> +    libsForQt5.qt5.qtbase
> +    libsForQt5.qt5.qtmultimedia
> +    libsForQt5.qt5.qtsvg
> +    libsForQt5.qt5.qttools
> +    libsForQt5.qt5.qtgraphicaleffects
> +    libsForQt5.qt5.qtx11extras

```suggestion
    qtbase
    qtmultimedia
    qtsvg
    qtgraphicaleffects
    qtx11extras
```
isn't qttools native
