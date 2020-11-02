From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pipewire: 0.3.13 -> 0.3.15
Date: Mon, 02 Nov 2020 18:43:57 +0000
Message-ID: <102514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102514
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

/nix/store/whfvrjrv3wdcz8bfybm9ha7vclka8knc-pipewire-0.3.13	 326.9M
/nix/store/k9fnfpf6s7rjb3k7yv6230gn0yry1hnm-pipewire-0.3.14	 327.1M
```
cd nixpkgs/nixos/tests/installed-tests
nix-build -A pipewire

[...]
machine # [   22.407894] gnome-desktop-testing-runner[679]: PASS: pipewire-0.3/spa-benchmark-dict.test
machine # [   22.423440] gnome-desktop-testing-runner[679]: PASS: pipewire-0.3/pw-test-client.test
machine # [   22.438886] gnome-desktop-testing-runner[679]: PASS: pipewire-0.3/pw-test-properties.test
machine # [   22.505593] gnome-desktop-testing-runner[679]: PASS: pipewire-0.3/pw-test-context.test
machine # [   23.001419] gnome-desktop-testing-runner[679]: Executing: pipewire-0.3/spa-stress-ringbuffer.test
machine # [   24.529835] gnome-desktop-testing-runner[679]: PASS: pipewire-0.3/spa-stress-ringbuffer.test
machine # [   24.545912] gnome-desktop-testing-runner[679]: PASS: pipewire-0.3/spa-test-node.test
machine # [   24.559084] gnome-desktop-testing-runner[679]: PASS: pipewire-0.3/spa-test-utils.test
machine # [   24.575278] gnome-desktop-testing-runner[679]: PASS: pipewire-0.3/pw-test-array.test
machine # [   24.584764] gnome-desktop-testing-runner[679]: SUMMARY: total=25; passed=25; skipped=0; failed=0; user=4.4s; system=11.1s; maxrss=5444
(25.83 seconds)
(25.83 seconds)
test script finished in 25.85s
cleaning up
killing machine (pid 9)
(0.00 seconds)
/nix/store/80l3257a0xl15ciklmcd2g807brfw28x-vm-test-run-pipewire-0.3.14
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102514
base-commit: 6e089d30148953df7abb3a1167169afc7848499c
