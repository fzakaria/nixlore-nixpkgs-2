From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pacman miss dependencies fakeroot
Date: Fri, 28 Jul 2023 07:21:19 +0000
Message-ID: <245839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245839
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
$ nix-shell -p pacman
$ makepkg
==> ERROR: Cannot find the fakeroot binary.
```
`fakeroot` doesn't come from <https://archlinux.org/packages/core/x86_64/pacman/>, it comes from <https://archlinux.org/packages/core/any/base-devel/>.

### Notify maintainers

@SamLukeYes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245839
