From: "valff" <valff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Shotwell: doesn't show thumbnails for video files
Date: Thu, 19 May 2022 13:10:19 +0000
Message-ID: <173615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173615
X-GitHub-Login: valff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shotwell can't build thumbnails for video files. `shotwell` package has an additional executable `libexec/shotwell/shotwell-video-thumbnailer`, which is broken. When run manually, it fails with this message:

```
** (shotwell-video-thumbnailer:57405): WARNING **: 16:06:31.918: shotwell-video-thumbnailer.vala:103: no element "gdkpixbufsink"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173615
