From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maui-shell: init at 0.5.6
Date: Sat, 17 Dec 2022 10:15:31 +0000
Message-ID: <205800.rc1051379878@nixpkgs.nixlore.dev>
In-Reply-To: <205800@nixpkgs.nixlore.dev>
References: <205800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205800#discussion_r1051379878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/maui/default.nix b/pkgs/desktops/maui/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +      kpeople kdesu kactivities-stats
> +      ktexteditor kinit kunitconversion
> +      kitemmodels phonon polkit-qt kauth
> +      polkit-kde-agent polkit mauikit mauikit-filebrowsing
> +      plasma-nm bluedevil kdelibs4support plasma-pa bluez-qt
> +      maui-core
> +      mauiman
> +      cask-server

```suggestion
  buildInputs = [
    extra-cmake-modules kwindowsystem 
    kconfig knotifications ki18n kio 
    krunner kactivities qtbase qtquickcontrols2 
    kwayland prison kpackage knotifyconfig kidletime 
    kpeople kdesu kactivities-stats
    ktexteditor kinit kunitconversion
    kitemmodels phonon polkit-qt kauth
    polkit-kde-agent polkit mauikit mauikit-filebrowsing
    plasma-nm bluedevil kdelibs4support plasma-pa bluez-qt
    maui-core
    mauiman
    cask-server
```
