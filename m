From: "thalesmg" <thalesmg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ats2: 0.3.13 -> 0.4.1
Date: Sun, 11 Oct 2020 01:48:05 +0000
Message-ID: <100196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100196
X-GitHub-Login: thalesmg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I have another PR updating ATS2 to 0.4.0 since January ( #78551 ), but another version was released in the meantime. =)

###### Things done

I've compiled a simple Hello World program with the current 0.4.1 version.

Closure size comparison:

```
/nix/store/j6wfc97p0p19g1wgd1f6d56q0g792alp-ats2-0.3.13	   50863880 
/nix/store/waabcfccjfqdpfvfb7lki5whvrnxndki-ats2-0.4.1	   45984152
```

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/100196
base-commit: 184e3824eb169aea471ecde8136deb05cdd5a62d
