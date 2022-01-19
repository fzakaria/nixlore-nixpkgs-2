From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] live555: 2019.11.22 -> 2022.01.21
Date: Wed, 19 Jan 2022 21:22:31 +0000
Message-ID: <155725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155725
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix #138686.

###### Things done
Tested that playing RTSP streams in VLC still works.

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested compilation of packages that depend on this change: live555 and vlc
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/155725
base-commit: 1106e43829ee8ae5f9233a36022b24c6707ca736
