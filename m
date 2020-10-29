From: "krolokis-0xdf3" <krolokis-0xdf3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add gdk-pixbuf support to libavif
Date: Thu, 29 Oct 2020 15:35:43 +0000
Message-ID: <102063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102063
X-GitHub-Login: krolokis-0xdf3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
libavif should be configure to build the gdk-pixbuf module

**To Reproduce**
Steps to reproduce the behavior:
1. gtk applications don't support the AVIF format

**Expected behavior**
Open avif files with eog or generate thumbnails in Nautilus

**Additional context**
- [Upstream bug report](https://github.com/AOMediaCodec/libavif/pull/182)

**Notify maintainers**
@mkg20001

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102063
