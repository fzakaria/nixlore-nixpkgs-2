From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] release-cross.nix: add amjoseph as maintainer for powerpc64*, mips64*
Date: Sun, 17 Jul 2022 04:00:07 +0000
Message-ID: <181800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181800
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The Nixpkgs wiki [says](https://nixos.wiki/wiki/Nixpkgs/Contributing):

> Maintainers will receive emails from Hydra when package builds enters a failed state.

I would like to receive emails from Hydra when the boostrap-files for mips64el-linux or powerpc64le-linux re-enter a failed state.  I figure that adding myself to the maintainers field here is the easiest way to make that happen.

Apologies for the fairly clumsy platform conditional.  If there is a cleaner way to write this please let me know.  I don't think it's possible to extract the `hostPlatform` from a derivation; maybe we should start putting `hostPlatform` in `passthru`?

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/181800
base-commit: ff0e4cfbcd7881f50caa788ebd488e2e6f782431
