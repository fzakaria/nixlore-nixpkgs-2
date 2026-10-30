From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kvmtool: 0-unstable-2026-08-06 -> 0-unstable-2026-12-11
Date: Fri, 30 Oct 2026 15:18:45 +0000
Message-ID: <581013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581013
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030151845.tUkUcRjiH_s1LbYYhMK6fVUjydWhalJ8jc4G5OFoZp0@z>

Bump kvmtool to its latest master, `0-unstable-2026-12-11` (9d878d91b34f). kvmtool now has all the fixes this PR used to fetch, so the package needs no patches.

The second commit drops `-Wno-error=discarded-qualifiers`, which kvmtool no longer needs since its const fixes from June 2026: [63a29eb4e73e](https://git.kernel.org/will/kvmtool/c/63a29eb4e73e) ("disk/core: Do not modify const strings in disk_img_name_parser()") and [ddb340d8bcd4](https://git.kernel.org/will/kvmtool/c/ddb340d8bcd4) ("virtio: Do not modify const strings in virtio_9p_rootdir_parser()").

I used Claude Code (Claude Opus 5.5 and Claude Fable 5.2) in the process.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
  - [x] riscv32-linux (cross from x86_64-linux)
  - [x] riscv64-linux (cross from x86_64-linux)
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581013
base-commit: b2b65c6b96acb5588fabbad157ba2b89c0bf2135
