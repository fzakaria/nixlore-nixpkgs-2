From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging request: realsense-viewer
Date: Mon, 21 Mar 2022 17:46:28 +0000
Message-ID: <165140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165140
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

![](https://raw.githubusercontent.com/wiki/IntelRealSense/librealsense/res/realsense-viewer-backup.gif)

Realsense-viewer is an official application for playing around with Intel® RealSense™ depth cameras (D400 series and the SR300).
We already have [librealsense](https://github.com/NixOS/nixpkgs/blob/nixos-21.11/pkgs/development/libraries/librealsense/default.nix#L72) in nixpkgs, but it does not include all of the official tools:

```
$ ls /nix/store/sgcm8np2ix9vjal8safbwc773b5imwid-librealsense-2.45.0/bin 
rs-color    rs-distance           rs-fw-update        rs-pose-and-image  rs-save-to-disk
rs-convert  rs-enumerate-devices  rs-hello-realsense  rs-pose-predict    rs-terminal
rs-depth    rs-fw-logger          rs-pose             rs-record
```


**Metadata**

* homepage URL: https://github.com/IntelRealSense/librealsense/tree/master/tools/realsense-viewer
* source URL: https://github.com/IntelRealSense/librealsense/tree/master/tools/realsense-viewer 
* license: asl20
* platforms: unix

@brian-dawn :pray:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165140
