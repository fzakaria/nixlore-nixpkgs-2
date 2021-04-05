From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:51:24 +0000
Message-ID: <108366.rc607378916@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.41ae3b2d940f@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.41ae3b2d940f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607378916
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/unity8/default.nix b/pkgs/desktops/lomiri/unity8/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    substituteInPlace tests/uqmlscene/CMakeLists.txt \
> +      --replace 'set_target_properties(uqmlscene PROPERTIES INCLUDE_DIRECTORIES $''\{XCB_INCLUDE_DIRS})' \
> +        'include_directories($''\{XCB_INCLUDE_DIRS})'
> +  '';
> +
> +  nativeBuildInputs = [ cmake cmake-extras ];
> +
> +  buildInputs = [ unity-api geonames qmenumodel ubuntu-app-launch gnome3.gnome-desktop gtk3 mir_1 ubuntu-ui-toolkit libqtdbustest libqtdbusmock qtbase system-settings indicator-network gsettings-qt deviceinfo dbus-test-runner libusermetrics lightdm_qt xvfb_run ubuntu-download-manager libevdev qtquickcontrols2 pam properties-cpp ];

```suggestion
  buildInputs = [ unity-api geonames qmenumodel ubuntu-app-launch gnome3.gnome-desktop gtk3 mir_1
    ubuntu-ui-toolkit libqtdbustest libqtdbusmock qtbase system-settings indicator-network gsettings-qt
    deviceinfo dbus-test-runner libusermetrics lightdm_qt xvfb_run ubuntu-download-manager libevdev
    qtquickcontrols2 pam properties-cpp ];
```
