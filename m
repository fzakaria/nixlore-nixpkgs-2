From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] nixos/jitsi-meet: init
Date: Mon, 06 Jul 2020 15:23:56 +0000
Message-ID: <92468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92468
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
**Please Read: The previous PR exploded with feature requests and nitpicks. The goal of this PR is to provide a minimum viable product that can be merged into nixpkgs. Additional features and improvements can be added as followup PRs later.**

A few friends and me are using the Jitsi Meet module by mmilata since a while and I want to get it merged into nixpkgs.
However I don't have the resources to maintain Jitsi Meet in nixpkgs long-term. I am still looking for someone to help me with that.

### TODO

- [ ] Update packages
- [ ] Let's Encrypt based shared certificates for prosody and the ji* services
- [ ] Manual section / documentation on how to set up

### Nice to have
- [ ] One more extensive test would be good, at least with two clients joining the room

### Out of scope for this PR

- Build packages from source
- Reliable OCR-based tests for video

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92468
base-commit: 9b763e2e0912d1ec0b52e2d0b67767774d9203ea
