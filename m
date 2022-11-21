From: "tsjnachos117" <tsjnachos117@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package request: vgtmpeg (ffmpeg fork)
Date: Mon, 21 Nov 2022 04:13:11 +0000
Message-ID: <202137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202137
X-GitHub-Login: tsjnachos117
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
vgtmpeg: ffmpeg fork with hooks for [libdvdread-vgtmpeg (modified libdvdread)](https://github.com/vigata/libdvdread-vgtmpeg) & libbluray

**Metadata**

* homepage URL: https://github.com/vigata/vgtmpeg
* source URL: https://github.com/vigata/vgtmpeg
* license: gpl2
* platforms: MacOS X (Darwin?), Windows, GNU/Linux

Please note: if you have upstream libdvdread dev headers installed, they must be removed (or at least inaccessible to the build system) during build time, or the program won't build. Other than that, this program is built the same way as ffmpeg. IDK if the same applies to libbluray, as I don't even have a Blu-Ray player, much less a need for the lib.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202137
