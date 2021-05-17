From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rhythmbox: no AAC support (by default)
Date: Mon, 17 May 2021 09:13:45 +0000
Message-ID: <123335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123335
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default set of gstreamer modules in there (apparently) doesn't allow decoding AAC, which I consider a problem.  Therefore I propose to extend the set, but there are two options: `gst-plugins-bad` ([doesn't sound nice](https://gstreamer.freedesktop.org/documentation/additional/splitup.html)) and `gst-libav` (a little weird to use ffmpeg there).  I briefly tested both.

/cc maintainer @rasendubi.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123335
