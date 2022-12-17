From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maui-shell: init at 0.5.6
Date: Sat, 17 Dec 2022 10:15:09 +0000
Message-ID: <205800.rc1051379835@nixpkgs.nixlore.dev>
In-Reply-To: <205800@nixpkgs.nixlore.dev>
References: <205800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205800#discussion_r1051379835
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/maui/default.nix b/pkgs/desktops/maui/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  kpeople, kdesu, kactivities-stats,
> +  ktexteditor, kinit, kunitconversion,
> +  kitemmodels, phonon, polkit-qt, kauth,
> +  polkit-kde-agent, polkit, mauikit, mauikit-filebrowsing,
> +  bluedevil, plasma-pa, plasma-nm, kdelibs4support, bluez-qt
> +, maui-core
> +, cask-server
> +, mauiman }:

```suggestion
, extra-cmake-modules, kwindowsystem, kconfig, knotifications, ki18n, kio
, krunner, kactivities, kwayland, prison, kpackage, knotifyconfig, kidletime
, kpeople, kdesu, kactivities-stats
, ktexteditor, kinit, kunitconversion
, kitemmodels, phonon, polkit-qt, kauth
, polkit-kde-agent, polkit, mauikit, mauikit-filebrowsing
, bluedevil, plasma-pa, plasma-nm, kdelibs4support, bluez-qt
, maui-core
, cask-server
, mauiman
}:
```
