From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.4.5.62; carla: 2.5.1 -> 2.5.3
Date: Fri, 24 Feb 2023 21:12:43 +0000
Message-ID: <217424.rc1117657269@nixpkgs.nixlore.dev>
In-Reply-To: <217424@nixpkgs.nixlore.dev>
References: <217424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217424#discussion_r1117657269
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/carla/common.nix b/pkgs/applications/audio/carla/common.nix
> @@ -0,0 +1,109 @@
> [...]
> +, hash
> +}:
> +
> +assert withFrontend -> python3Packages ? pyqt5;
> +assert withQt -> qtbase != null;
> +assert withQt -> wrapQtAppsHook != null;
> +assert withGtk2 -> gtk2 != null;
> +assert withGtk3 -> gtk3 != null;

```suggestion
```
that will never be the case in nixpkgs
