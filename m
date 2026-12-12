From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] craft-fonts: 0-unstable-2026-10-25 -> 0-unstable-2026-11-15
Date: Sat, 12 Dec 2026 19:44:29 +0000
Message-ID: <601496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601496
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212194429.bVMi9AWpDCpVB9pW0wlRf-TdAaH2nt_lrECjZel09fU@z>

Update Craft Fonts to the November 15 snapshot, adding eight Noto Sans families. Preserve the application-facing manifest layout and install the upstream attribution and license files. Builds passed on x86_64 Linux and Apple Silicon, and all 73 manifest references resolved with matching font hashes.

[Craft Fonts source comparison](https://github.com/storytold/craft-fonts/compare/aced4137c022f1f587624d48e81ec77e1914a9cc...cc9269cd8d8258785dac603fba3122e5d2556795)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux (emulated)
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] 73 manifest references, font hashes and license paths
  - [x] Fontconfig scan (`fc-scan`) for all eight added families
  - [x] Ran `nixpkgs-review` on this PR (`craft-fonts` on `x86_64-linux` and `aarch64-linux`). See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Assisted-by: OpenAI Codex (GPT-6.2-sol). The contributor selected the summary and supplied it for the description.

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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601496
base-commit: 560a17fc53506853ba4e2992245576e77e4cb0d8
