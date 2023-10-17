From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.applet-window-appmenu: init at unstable-2022-06-27
Date: Tue, 17 Oct 2023 12:10:22 +0000
Message-ID: <259478.rc1362012226@nixpkgs.nixlore.dev>
In-Reply-To: <259478.rc1359669841@nixpkgs.nixlore.dev>
References: <259478@nixpkgs.nixlore.dev> <259478.rc1359669841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259478#discussion_r1362012226
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/applet-window-appmenu/default.nix b/pkgs/development/libraries/applet-window-appmenu/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +, plasma-workspace
> +, libSM
> +, qtx11extras
> +, kwindowsystem
> +, libdbusmenu
> +}:
> +
> +mkDerivation rec {

~It doesn't build that way.~
```
qtPreHook
Error: wrapQtAppsHook is not used, and dontWrapQtApps is not set.
error: builder for '/nix/store/gk00f0zyxbr9rc3hnrmfk2da5isaby6r-applet-window-appmenu-unstable-2022-06-27.drv' failed with exit code 1;
       last 2 log lines:
       > qtPreHook
       > Error: wrapQtAppsHook is not used, and dontWrapQtApps is not set.
       For full logs, run 'nix log /nix/store/gk00f0zyxbr9rc3hnrmfk2da5isaby6r-applet-window-appmenu-unstable-2022-06-27.drv'.
```

UPD: it does now. Fixed.
