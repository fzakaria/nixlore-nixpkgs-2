From: "swthorn" <swthorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qFlipper crashes when choosing the "install from file" option.
Date: Mon, 07 Aug 2023 11:42:16 +0000
Message-ID: <247724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247724
X-GitHub-Login: swthorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The qFlipper package (firmware installation utility for the Flipper Zero) crashes when trying to chose a firmware image by file. Based on my search of prior issues, this seems to be a simple fix. However, I am not knowledgeable enough in Nix (yet) to make a PR.

(qFlipper:15051): GLib-GIO-ERROR **: 07:30:08.053: Settings schema 'org.gtk.Settings.FileChooser' is not installed

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install qFlipper package
2. Have a Flipper Zero connected to the PC and configured via USB, such that no errors appear and qFlipper is able to talk to your Flipper zero.
3. Select to "Install from file" a firmware image.

### Expected behavior
The file picker opens and I am able to select a file. qFlipper doesn't crash.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/62764299/e9d833be-13be-44ab-a20b-85d14804374e)


### Additional context
I found some previous issues where people mentioned to add the wrapGApps option, but it seems qFlipper has this option already? https://github.com/NixOS/nixpkgs/blob/9bd2b892a146a6f72d892f368811b381e14d4b08/pkgs/tools/misc/qflipper/default.nix#L9

https://github.com/NixOS/nixpkgs/issues/111368
https://github.com/NixOS/nixpkgs/issues/149812
https://github.com/NixOS/nixpkgs/pull/195985

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247724
