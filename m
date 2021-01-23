From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] plasma5: 5.20 -> 5.21
Date: Sat, 23 Jan 2021 12:16:29 +0000
Message-ID: <110536.rc563145892@nixpkgs.nixlore.dev>
In-Reply-To: <110536.patch.0fee087473c6@nixpkgs.nixlore.dev>
References: <110536@nixpkgs.nixlore.dev> <110536.patch.0fee087473c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110536#discussion_r563145892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-browser-integration.nix b/pkgs/desktops/plasma-5/plasma-browser-integration.nix
> @@ -3,7 +3,7 @@
>    extra-cmake-modules,
>    qtbase,
>    kfilemetadata, kio, ki18n, kconfig , kdbusaddons, knotifications, kpurpose,
> -  krunner, kwindowsystem, kactivities,
> +  krunner, kwindowsystem, kactivities, plasma-workspace,

```suggestion
  krunner, kwindowsystem, kactivities, plasma-workspace
```
