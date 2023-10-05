From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obs-studio is vendoring libcef
Date: Thu, 05 Oct 2023 11:22:09 +0000
Message-ID: <259165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259165
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

libcef is [vendored into obs-studio](https://github.com/NixOS/nixpkgs/blob/275432f57622307e7d829f82fee58a71d45129ca/pkgs/applications/video/obs-studio/default.nix#L117-L127). Space-wise this is a little wasteful, and makes tracking file provenance less easy. If possible, it would be preferable to use symlinks instead.

[Quoting @delroth](https://github.com/NixOS/nixpkgs/issues/258048#issuecomment-1748663865):

> OTOH if this is really just vendored without any modifications it should probably be symlinked instead. Not only would that help us with security tracking in cases like this, but it's a 300MB binary duplicated for (likely?) no good reason.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259165
