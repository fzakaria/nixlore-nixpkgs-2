From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] thelounge: re-apply 'write out default path'
Date: Wed, 10 Jun 2020 16:26:35 +0000
Message-ID: <90069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90069
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-apply
https://github.com/NixOS/nixpkgs/pull/70318/commits/df2f8d915051d3d494ba7cb572c66c84bef84dcf#diff-55e70513e1cc0032a186d6b7b367679aR128-R130

(cc https://github.com/NixOS/nixpkgs/pull/70318)

It seems like this got lost in #89184:

https://github.com/NixOS/nixpkgs/commit/6602f87384eb0e6f8caf0a23eca48f896fedb8b7#diff-55e70513e1cc0032a186d6b7b367679aL126-L131

https://github.com/NixOS/nixpkgs/commit/6602f87384eb0e6f8caf0a23eca48f896fedb8b7#diff-f7e3726c9a96ebbbffbb4e2ac12ba6d7R126-R128

With nice inline previews:

Before:
https://github.com/NixOS/nixpkgs/blob/33f1160930b30c239aed2be796ee79f59c594a92/pkgs/development/node-packages/default-v10.nix#L126-L131

After:
https://github.com/NixOS/nixpkgs/blob/6602f87384eb0e6f8caf0a23eca48f896fedb8b7/pkgs/development/node-packages/default-v12.nix#L126-L128

###### Motivation for this change

My `thelounge`-instance died after upgrading to the latest `nixos-unstable`.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90069
base-commit: a691394d18a182e9e564c380125b542acfb03931
