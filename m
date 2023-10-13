From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.applet-window-appmenu: init at unstable-2022-06-27
Date: Fri, 13 Oct 2023 23:20:35 +0000
Message-ID: <259478.rc1358953919@nixpkgs.nixlore.dev>
In-Reply-To: <259478.patch.0cd23f39223a@nixpkgs.nixlore.dev>
References: <259478@nixpkgs.nixlore.dev> <259478.patch.0cd23f39223a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259478#discussion_r1358953919
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/applet-window-appmenu/default.nix b/pkgs/development/libraries/applet-window-appmenu/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +, qtx11extras
> +, kwindowsystem
> +, libdbusmenu
> +}:
> +
> +mkDerivation rec {
> +  pname = "applet-window-appmenu";
> +  version = "unstable-27-06-2022";

```suggestion
  version = "unstable-2022-06-27";
```
