From: "iceman-p" <iceman-p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] go-ethereum: 1.10.4 -> 1.10.5
Date: Sun, 18 Jul 2021 15:08:26 +0000
Message-ID: <130558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130558
X-GitHub-Login: iceman-p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Ran nixpkgs-update locally after not seeing an update for go-ethereum; there are 17 days remaining until the EIP-1559 hard fork. This should also be backported to 21.05, but I don't know how to do that. Please double check this for accuracy since this is the first time I've tried to do anything re: nixpkgs.)

---

meta.description for go-ethereum is: "Official golang implementation of the Ethereum protocol"

meta.homepage for go-ethereum is: "https://geth.ethereum.org/"

meta.changelog for go-ethereum is: ""

###### Updates performed
- Golang update

###### To inspect upstream changes

- [Release on GitHub](https://github.com/ethereum/go-ethereum/releases/tag/v1.10.5)

- [Compare changes on GitHub](https://github.com/ethereum/go-ethereum/compare/v1.10.4...v1.10.5)

###### Impact

**Checks done** (click to expand)
---

- built on NixOS
- The tests defined in `passthru.tests`, if any, passed
- /nix/store/j2k9cd72pi6b6j6mxfmllfpwkcqclxnk-go-ethereum-1.10.5/bin/abidump passed the binary check.
- /nix/store/j2k9cd72pi6b6j6mxfmllfpwkcqclxnk-go-ethereum-1.10.5/bin/rlpdump passed the binary check.
- /nix/store/j2k9cd72pi6b6j6mxfmllfpwkcqclxnk-go-ethereum-1.10.5/bin/evm passed the binary check.
- /nix/store/j2k9cd72pi6b6j6mxfmllfpwkcqclxnk-go-ethereum-1.10.5/bin/abigen passed the binary check.
- /nix/store/j2k9cd72pi6b6j6mxfmllfpwkcqclxnk-go-ethereum-1.10.5/bin/puppeth passed the binary check.
- /nix/store/j2k9cd72pi6b6j6mxfmllfpwkcqclxnk-go-ethereum-1.10.5/bin/faucet passed the binary check.
- /nix/store/j2k9cd72pi6b6j6mxfmllfpwkcqclxnk-go-ethereum-1.10.5/bin/p2psim passed the binary check.
- /nix/store/j2k9cd72pi6b6j6mxfmllfpwkcqclxnk-go-ethereum-1.10.5/bin/geth passed the binary check.
- /nix/store/j2k9cd72pi6b6j6mxfmllfpwkcqclxnk-go-ethereum-1.10.5/bin/ethkey passed the binary check.
- /nix/store/j2k9cd72pi6b6j6mxfmllfpwkcqclxnk-go-ethereum-1.10.5/bin/checkpoint-admin passed the binary check.
- /nix/store/j2k9cd72pi6b6j6mxfmllfpwkcqclxnk-go-ethereum-1.10.5/bin/bootnode passed the binary check.
- /nix/store/j2k9cd72pi6b6j6mxfmllfpwkcqclxnk-go-ethereum-1.10.5/bin/devp2p passed the binary check.
- /nix/store/j2k9cd72pi6b6j6mxfmllfpwkcqclxnk-go-ethereum-1.10.5/bin/clef passed the binary check.
- 13 of 13 passed binary check by having a zero exit code.
- 9 of 13 passed binary check by having the new version present in output.
- found 1.10.5 with grep in /nix/store/j2k9cd72pi6b6j6mxfmllfpwkcqclxnk-go-ethereum-1.10.5
- found 1.10.5 in filename of file in /nix/store/j2k9cd72pi6b6j6mxfmllfpwkcqclxnk-go-ethereum-1.10.5

---

**Rebuild report** (if merged into master) (click to expand)
```
1 total rebuild path(s)

1 package rebuild(s)

0 x86_64-linux rebuild(s)
0 i686-linux rebuild(s)
0 x86_64-darwin rebuild(s)
0 aarch64-linux rebuild(s)


First fifty rebuilds by attrpath
go-ethereum
```
**Instructions to test this update** (click to expand)
---

Build yourself:
```
nix-build -A go-ethereum https://github.com/iceman-p/nixpkgs/archive/c034146099d96c454a176f7fbcdd8d2b91769e80.tar.gz
```
After you've downloaded or built it, look at the files and if there are any, run the binaries:
```
ls -la /nix/store/j2k9cd72pi6b6j6mxfmllfpwkcqclxnk-go-ethereum-1.10.5
ls -la /nix/store/j2k9cd72pi6b6j6mxfmllfpwkcqclxnk-go-ethereum-1.10.5/bin
```
---

### Pre-merge build results

NixPkgs review skipped

---

###### Maintainer pings

cc @adisbladis @lionello @xrelkd @RaghavSood @kalbasit for testing.
Done.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/130558
base-commit: 20117e607d3dd91bef0136220e0056c0827e2854
