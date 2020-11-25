From: "ztzg" <ztzg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] zookeeper: 3.4.12 -> 3.6.2 & assorted changes
Date: Wed, 25 Nov 2020 12:23:07 +0000
Message-ID: <104889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104889
X-GitHub-Login: ztzg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

  * [Apache ZooKeeper 3.4 End-of-Life 1st June, 2020](https://mail-archives.apache.org/mod_mbox/zookeeper-user/202004.mbox/%3C41A7EC67-D8F4-4C3A-B2DB-C2741C2EECA3%40apache.org%3E)
  * [Apache ZooKeeper 3.6.2 released](https://mail-archives.apache.org/mod_mbox/zookeeper-user/202009.mbox/%3CCACcefgfE-iDmmq3s7r1oRbvg1jY9QPF%3D3%3D2se-4SrEPtUqULng%40mail.gmail.com%3E)
  * [Apache ZooKeeper 3.6.2 is the latest stable release](https://zookeeper.apache.org/releases.html)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` (actually: `nixpkgs-review rev 67b116cd3b6`)
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after) (minimal; smaller for main package.)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104889
base-commit: 253de1fcdb3b82a74a0bf128a7ae2a7b2fed0932
