From: "hervyqa" <hervyqa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PlasmaTube can't play video
Date: Thu, 25 May 2023 05:50:34 +0000
Message-ID: <233925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233925
X-GitHub-Login: hervyqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

plasmatube can't play the video (black screen). probably need to add a `youtube-dl` dependency or similar.

### Steps To Reproduce
Steps to reproduce the behavior:

```
  environment.systemPackages = [
    pkgs.libsForQt5.plasmatube
  ];
```

### Expected behavior

plasmatube can play videos from youtube.

### Screenshots

![Screenshot_20230525_124845](https://github.com/NixOS/nixpkgs/assets/45872139/4948ce0b-5937-48a5-a378-7b2951af0004)

### Additional context

```
➜  plasmatube
qrc:/videoplayer/VideoControls.qml:237:5: QML Dialog: Binding loop detected for property "implicitHeight"
qrc:/videoplayer/VideoControls.qml:237:5: QML Dialog: Binding loop detected for property "implicitHeight"
kf.kirigami: (qrc:/SettingsPage.qml:9:1: module "org.kde.kirigamiaddons.labs.mobileform" is not installed
    import org.kde.kirigamiaddons.labs.mobileform 0.1 as MobileForm
    ^)
qrc:/components/Sidebar.qml:9:1: QML Sidebar: Binding loop detected for property "contentHeight"
file:///nix/store/rjsdk6l5xmgm7wknh7xsm98ap3rxcqzi-kirigami2-5.106.0/lib/qt-5.15.9/qml/org/kde/kirigami.2/ScrollablePage.qml:199:9: QML MouseArea: Binding loop detected for property "implicitHeight"
file:///nix/store/rjsdk6l5xmgm7wknh7xsm98ap3rxcqzi-kirigami2-5.106.0/lib/qt-5.15.9/qml/org/kde/kirigami.2/ScrollablePage.qml:199:9: QML MouseArea: Binding loop detected for property "implicitHeight"
file:///nix/store/rjsdk6l5xmgm7wknh7xsm98ap3rxcqzi-kirigami2-5.106.0/lib/qt-5.15.9/qml/org/kde/kirigami.2/ContextDrawer.qml:135:9: QML ListView: Binding loop detected for property "topMargin"
Cannot load libcuda.so.1
file:///nix/store/rjsdk6l5xmgm7wknh7xsm98ap3rxcqzi-kirigami2-5.106.0/lib/qt-5.15.9/qml/org/kde/kirigami.2/ScrollablePage.qml:199:9: QML MouseArea: Binding loop detected for property "implicitHeight"
file:///nix/store/rjsdk6l5xmgm7wknh7xsm98ap3rxcqzi-kirigami2-5.106.0/lib/qt-5.15.9/qml/org/kde/kirigami.2/ScrollablePage.qml:199:9: QML MouseArea: Binding loop detected for property "implicitHeight"
[ytdl_hook] ERROR: [youtube] 69mzZqcM0qw: Video unavailable. This video is not available
[ytdl_hook] youtube-dl failed: unexpected error occurred
No protocol handler found to open URL ytdl://69mzZqcM0qw
The protocol is either unsupported, or was disabled at compile-time.
[ytdl_hook] ERROR: [youtube] 69mzZqcM0qw: This video is not available
[ytdl_hook] youtube-dl failed: unexpected error occurred
```

### Notify maintainers
@dotlambda

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.3, NixOS, 23.05 (Stoat), 23.05beta78.04aaf851167`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(hervyqa): `""`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233925
