From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fontconfig: missing manpages
Date: Fri, 13 Nov 2020 13:20:15 +0000
Message-ID: <103695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103695
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The fontconfig package is missing its manpages.

**To Reproduce**

```
$ nix shell github:NixOS/Nixpkgs/nixos-unstable#fontconfig

$ man 1 fc-cache
No manual entry for fc-cache in section 1
```

**Expected behavior**

The fontconfig package should have manpages.

**Additional context**

I already opened an upstream ticket a while ago: https://gitlab.freedesktop.org/fontconfig/fontconfig/-/issues/256

Also my failed attempts to add manpages can be found here: https://github.com/erictapen/nixpkgs/tree/fontconfig-manpages

**Notify maintainers**

@vcunat , also pinging @jtojnar @worldofpeace as they recently edited the file.

**Metadata**
I guess this can be skipped since I tested on `nixos-unstable`.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: fontconfig
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103695
