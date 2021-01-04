From: "esotericnonsense" <esotericnonsense@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libcst: fix python 3.6 support
Date: Mon, 04 Jan 2021 17:17:25 +0000
Message-ID: <108408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108408
X-GitHub-Login: esotericnonsense
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 'dataclasses' module is a required dependency of libcst.
Python >= 3.7 include this module natively.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108408
base-commit: bf77245202a01e542a38ba74a8800b80070eb28f
