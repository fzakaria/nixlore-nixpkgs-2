From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] fetchDebianPatch: do not assume `.patch` extension (v2)
Date: Thu, 14 Sep 2023 19:59:12 +0000
Message-ID: <255175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255175
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- Changed `fetchDebianPatch` to expect the `patch`'s full filename (incl. extension)
- Consequently updated documentation and `pysimplesoap` derivation.
- Use `fetchDebianPatch` in `pdfchain`

This is another take on #253661, including the requested changes and necessary fixup.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/255175
base-commit: 2cd86bf59a9441072f9d557099d4b6385c3a4582
