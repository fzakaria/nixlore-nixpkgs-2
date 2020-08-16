From: "ludovicc" <ludovicc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] mesos: 1.4.1 -> 1.10.0
Date: Sun, 16 Aug 2020 23:40:32 +0000
Message-ID: <95631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95631
X-GitHub-Login: ludovicc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

Upgrade Mesos from 1.4.1 to 1.10.0, fix this package broken since Dec 2019 and a dependency of Spark.

Need help to complete the packaging.

###### Things done

- refreshed nixos patch
- currently autoconfigure checks failing
```
checking google/protobuf/map.h usability... yes
checking google/protobuf/map.h presence... yes
checking for google/protobuf/map.h... yes
checking for /nix/store/ayiyc1a33cddxbgvrjhqh152inncbcn5-protobuf-3.6.1.3/include/google/protobuf/wrappers.proto... yes
checking for protoc... protoc
checking python2 module: google.protobuf... no
configure: error: failed to find required module google.protobuf
```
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95631
base-commit: 1551f30187eb1cc072592ccdff7f48745a244a9c
