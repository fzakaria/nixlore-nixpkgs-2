From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] hydrus: Update and improve package
Date: Sat, 24 Jul 2021 03:05:19 +0000
Message-ID: <131298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131298
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

While updating the package I came across many small bugs in the package
I think everything should now be included properly.

I've packaged pyzlma as well since that's a dependency, note that it has some C stuff included in it that I'm not sure what to do with: In https://matrix.to/#/!KqkRjyTEzAGRiZFBYT:nixos.org/$H3u4N1qdSCPZafVmkwQNElZE6BvCOFmw-dwHi_C-ALU?via=nixos.org&via=matrix.org&via=tchncs.de we came to the conclusion to just let it be for now. If you have any comments on it feel free to express them

swftools was marked as broken in #118934, but I'm not sure why. It compiles, but it might be broken for some other reason.
I've tested a couple of the binaries and they seem to work, so marking as unbroken

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/131298
base-commit: a378740356e1f5a091382f9e71889a084a23dc45
