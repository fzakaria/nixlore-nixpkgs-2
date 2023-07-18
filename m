From: "qjoly" <qjoly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pv-migrate: 1.1.0 -> 1.2.0
Date: Tue, 18 Jul 2023 02:50:03 +0000
Message-ID: <244097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244097
X-GitHub-Login: qjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://github.com/utkuozdemir/pv-migrate/commit/a53cd919316443c55b405da34ba919de08dc9014 chore(deps): update actions/checkout action to v3.4.0
    https://github.com/utkuozdemir/pv-migrate/commit/e427a9df55e20d0d07b6e4885700749521f3eab4 chore(deps): update actions/checkout action to v3.5.0
    https://github.com/utkuozdemir/pv-migrate/commit/7c0b418d0da1ca5e28536c10312b5d0fc21cf994 chore(deps): update actions/checkout action to v3.5.2
    https://github.com/utkuozdemir/pv-migrate/commit/4cf23972a1c633e1a7b5cd9bdb727bc2f9f12b7c chore(deps): update actions/setup-go action to v4
    https://github.com/utkuozdemir/pv-migrate/commit/2dbaef349d80644a5b3317681753802a48780656 chore(deps): update actions/setup-go action to v4.0.1
    https://github.com/utkuozdemir/pv-migrate/commit/4e4e1e12847af2ee336af524d0d37bbd5f671d83 chore(deps): update alpine docker tag to v3.17.3
    https://github.com/utkuozdemir/pv-migrate/commit/20ae4cd2be582d85bcbda83a8a9dd774185cbcb7 chore(deps): update alpine docker tag to v3.18.0
    https://github.com/utkuozdemir/pv-migrate/commit/1f25851764710b667143e7835c4d37a154205191 chore(deps): update alpine docker tag to v3.18.2
    https://github.com/utkuozdemir/pv-migrate/commit/80e34783d0e10fec7567fa9311a9837e865a4d9d chore(deps): update codecov/codecov-action action to v3.1.2
    https://github.com/utkuozdemir/pv-migrate/commit/06a74602d2f27401318bb09b2f3250b11105255b chore(deps): update codecov/codecov-action action to v3.1.3
    https://github.com/utkuozdemir/pv-migrate/commit/172193a3bb58195e829a8de39104fceec555d6be chore(deps): update codecov/codecov-action action to v3.1.4
    https://github.com/utkuozdemir/pv-migrate/commit/73fa114d381d739c75dc2a56cc9fa141e0780bf6 chore(deps): update dependency cilium/cilium-cli to v0.13.0
    https://github.com/utkuozdemir/pv-migrate/commit/245f078797b3ada3cb9a38aef62948d0e9c1704f chore(deps): update dependency cilium/cilium-cli to v0.13.1
    https://github.com/utkuozdemir/pv-migrate/commit/c032257a46e56f75e3e9dd3b4620d7aead0d70d5 chore(deps): update dependency cilium/cilium-cli to v0.13.2
    https://github.com/utkuozdemir/pv-migrate/commit/f02673f0b25c6266f51b400aab5ada01509e24f8 chore(deps): update dependency cilium/cilium-cli to v0.14.0
    https://github.com/utkuozdemir/pv-migrate/commit/ac9fcc67333a9d7430e8dab0697309c511af5f77 chore(deps): update dependency cilium/cilium-cli to v0.14.1
    https://github.com/utkuozdemir/pv-migrate/commit/d32cb7c46341ce9e47e3b1a85848b93813042369 chore(deps): update dependency cilium/cilium-cli to v0.14.2
    https://github.com/utkuozdemir/pv-migrate/commit/b4d6980c972ca181699e0513d6cb8104bd939af8 chore(deps): update dependency cilium/cilium-cli to v0.14.3
    https://github.com/utkuozdemir/pv-migrate/commit/25fc2bd74142316adccd5f0ae5ff3bede65b36c1 chore(deps): update dependency cilium/cilium-cli to v0.14.4
    https://github.com/utkuozdemir/pv-migrate/commit/9e1b6ecbf33896f6ef0eb3904ef423ce557e6de0 chore(deps): update dependency cilium/cilium-cli to v0.14.5
    https://github.com/utkuozdemir/pv-migrate/commit/c33e69cbaa874c81e4c0c2f8eb8ccc7441491d7f chore(deps): update dependency cilium/cilium-cli to v0.14.7
    https://github.com/utkuozdemir/pv-migrate/commit/88fd0c4bd02d67b9429be69e5080a6d2665f2f5f chore(deps): update dependency cilium/cilium-cli to v0.14.8
    https://github.com/utkuozdemir/pv-migrate/commit/c8b07b28a4ab69c9e5d025c06d2a8c7d52bbe1f6 chore(deps): update dependency golangci/golangci-lint to v1.52.0
    https://github.com/utkuozdemir/pv-migrate/commit/54a51b875a6753c4c1f0dd0c9b7f0c9fe37710a8 chore(deps): update dependency golangci/golangci-lint to v1.52.1
    https://github.com/utkuozdemir/pv-migrate/commit/5d1a9b2adcb2f090477fcc70982e0730335c045a chore(deps): update dependency golangci/golangci-lint to v1.52.2
    https://github.com/utkuozdemir/pv-migrate/commit/bd61a02e25d96fc88024b21422241bd88043d158 chore(deps): update dependency golangci/golangci-lint to v1.53.3
    https://github.com/utkuozdemir/pv-migrate/commit/a6e253017e745be7e44c8b5b1b25daa4e3d97e9c chore(deps): update dependency goreleaser/goreleaser to v1.16.2
    https://github.com/utkuozdemir/pv-migrate/commit/a9f79e1c38df0df784dc42174f1c6b505b04a993 chore(deps): update dependency goreleaser/goreleaser to v1.17.0
    https://github.com/utkuozdemir/pv-migrate/commit/39f24ff6390cb1bbb6d7bb8f297fe9ddf53f7f6f chore(deps): update dependency goreleaser/goreleaser to v1.17.1
    https://github.com/utkuozdemir/pv-migrate/commit/92b99ba4ba0dcfa224188a93924e464b93af7040 chore(deps): update dependency goreleaser/goreleaser to v1.17.2
    https://github.com/utkuozdemir/pv-migrate/commit/c9482415f11778ab9d9979e64d328c68b9a1ec34 chore(deps): update dependency goreleaser/goreleaser to v1.18.1
    https://github.com/utkuozdemir/pv-migrate/commit/c97280bb88b03429948d529b9f08033833fdb628 chore(deps): update dependency goreleaser/goreleaser to v1.18.2
    https://github.com/utkuozdemir/pv-migrate/commit/29336ba440b8f33407d6d9b484637c42d93eed01 chore(deps): update dependency kubernetes-sigs/kind to v0.18.0
    https://github.com/utkuozdemir/pv-migrate/commit/251a5d486b3d6f86353e7b80d0c27e7e30fdc032 chore(deps): update dependency kubernetes-sigs/kind to v0.19.0
    https://github.com/utkuozdemir/pv-migrate/commit/12bf9c12d4720e2f66e43ea2174622623aa0d770 chore(deps): update dependency kubernetes-sigs/kind to v0.20.0
    https://github.com/utkuozdemir/pv-migrate/commit/28da47cf08ae3f71afdc8181fe4115b8827788ad chore(deps): update dependency kyoh86/richgo to v0.3.12
    https://github.com/utkuozdemir/pv-migrate/commit/c3aa886edb69be0abbae3e775899041be14c22b1 chore(deps): update github actions
    https://github.com/utkuozdemir/pv-migrate/commit/bc286d0b0c170bebb2556810bfd1493ea2ab5dd2 chore(deps): update github actions
    https://github.com/utkuozdemir/pv-migrate/commit/e494919272666f41ddfaf81a232161ca13d72499 chore(deps): update github actions
    https://github.com/utkuozdemir/pv-migrate/commit/ebb978745da96416a6bb85f119b5020c6fec3440 chore(deps): update github actions
    https://github.com/utkuozdemir/pv-migrate/commit/bdc42c67ada67ab548761dfc7786305aef825dc6 chore(deps): update go packages
    https://github.com/utkuozdemir/pv-migrate/commit/f1c16db74d7bd603eb1b5fae14b1bf05b03c7962 chore(deps): update go packages to v0.26.2
    https://github.com/utkuozdemir/pv-migrate/commit/3cc05151095d4283d1a28ef51f7302b99656eda0 chore(deps): update go packages to v0.26.3
    https://github.com/utkuozdemir/pv-migrate/commit/f3c57a87b0273f2e8f9c06b0b85702660a11e6f5 chore(deps): update go packages to v0.27.0
    https://github.com/utkuozdemir/pv-migrate/commit/456ae4d0bc852f0122e26675dcac81cdfadebbb1 chore(deps): update go packages to v0.27.1
    https://github.com/utkuozdemir/pv-migrate/commit/a8ceb52a4cb6d616009686626d7f65a7c4a4cd34 chore(deps): update go packages to v0.27.2
    https://github.com/utkuozdemir/pv-migrate/commit/a6d98e43984da6b83002ad1521fb460cd2bd1963 chore(deps): update helm release metallb to v4.1.20
    https://github.com/utkuozdemir/pv-migrate/commit/dbdb1fd1f0c753bd572b1e2ed6e8a6bc205ffdf8 chore(deps): update helm release metallb to v4.1.21
    https://github.com/utkuozdemir/pv-migrate/commit/d921cd71007df9c95a647676ae6ade2c92c90a55 chore(deps): update helm release metallb to v4.1.22
    https://github.com/utkuozdemir/pv-migrate/commit/9f4d94557ba9b8b47de26a26ea02416a76939f4b chore(deps): update helm release metallb to v4.1.23
    https://github.com/utkuozdemir/pv-migrate/commit/8d81ddaeed9498ebc452a64723f8dea6eb99ca07 chore(deps): update helm release metallb to v4.2.0
    https://github.com/utkuozdemir/pv-migrate/commit/0a157b2720e2d38de145b0b28ac83184654a070d chore(deps): update helm release metallb to v4.4.1
    https://github.com/utkuozdemir/pv-migrate/commit/668e096d624867a6aaea4f64c4ec7c5e2e696cc7 chore(deps): update helm release metallb to v4.4.2
    https://github.com/utkuozdemir/pv-migrate/commit/b4c3bcaa0b19875b359396747a9a56c5ae218547 chore(deps): update helm release metallb to v4.5.1
    https://github.com/utkuozdemir/pv-migrate/commit/fe151b3e1b5afad9fef4c3d35c34d39f7b3c645e chore(deps): update helm release metallb to v4.5.2
    https://github.com/utkuozdemir/pv-migrate/commit/3f1cd9ee4c72c563f756330639212977f7bc7141 chore(deps): update helm release metallb to v4.5.4
    https://github.com/utkuozdemir/pv-migrate/commit/057d8c9fc72f835ff04015dc6f2e535cc147af78 chore(deps): update helm/kind-action action to v1.6.0
    https://github.com/utkuozdemir/pv-migrate/commit/5dc57a33eaa83450f5d77d14a911e5b9c3b4b58b chore(deps): update helm/kind-action action to v1.7.0
    https://github.com/utkuozdemir/pv-migrate/commit/b38120f0b9b73e23a876b058cb6b0beb97b8aefd chore(deps): update k8s.io/utils digest to 3019533
    https://github.com/utkuozdemir/pv-migrate/commit/ab2c684b9ccaee9a6ae5206c6d16a162216daf7f chore(deps): update k8s.io/utils digest to 38a27ef
    https://github.com/utkuozdemir/pv-migrate/commit/83530864e33626ba300d87afbae2d28fccd72e2a chore(deps): update k8s.io/utils digest to 9f67429
    https://github.com/utkuozdemir/pv-migrate/commit/a31683427869c551c08a3050f82ce4597579fa75 chore(deps): update k8s.io/utils digest to d77c459
    https://github.com/utkuozdemir/pv-migrate/commit/52b57d66b82a0f30113d2b830e60b8ad8d8d0284 chore(deps): update k8s.io/utils digest to d93618c
    https://github.com/utkuozdemir/pv-migrate/commit/0cede37b7046cf5e6f70d23c5d2bbe66d9d3437c chore(deps): update module github.com/schollz/progressbar/v3 to v3.13.1
    https://github.com/utkuozdemir/pv-migrate/commit/5f1ef62e490ca30830d5fcb08849d2be86c21f0a chore(deps): update module github.com/sirupsen/logrus to v1.9.2
    https://github.com/utkuozdemir/pv-migrate/commit/98ab3bec2f4994ec7c5ffe7e20bcc5304f2eebef chore(deps): update module github.com/sirupsen/logrus to v1.9.3
    https://github.com/utkuozdemir/pv-migrate/commit/8c05e27adc2c7307d582a6e63f1ad380cf08b996 chore(deps): update module github.com/spf13/cobra to v1.7.0
    https://github.com/utkuozdemir/pv-migrate/commit/164a4934e339302e2a4ad023effdec7ecb362c4a chore(deps): update module github.com/stretchr/testify to v1.8.2
    https://github.com/utkuozdemir/pv-migrate/commit/c5b8a81e628a0fc67d1507f2106c71f00583c889 chore(deps): update module github.com/stretchr/testify to v1.8.3
    https://github.com/utkuozdemir/pv-migrate/commit/05fd9468b99e3efe6000fb1b3a1463c551415c43 chore(deps): update module github.com/stretchr/testify to v1.8.4
    https://github.com/utkuozdemir/pv-migrate/commit/826a452aecc36c3fe2292abc07d3c21add4b8143 chore(deps): update module golang.org/x/crypto to v0.10.0
    https://github.com/utkuozdemir/pv-migrate/commit/04348231f4f52cad5d9630f66f5c046f357b6f25 chore(deps): update module golang.org/x/crypto to v0.11.0
    https://github.com/utkuozdemir/pv-migrate/commit/e41a51e2bad42f79719d963539a8b12f221754e8 chore(deps): update module golang.org/x/crypto to v0.7.0
    https://github.com/utkuozdemir/pv-migrate/commit/cc1301b11150fe8e1420df338edd832941f86329 chore(deps): update module golang.org/x/crypto to v0.8.0
    https://github.com/utkuozdemir/pv-migrate/commit/053683c095a8151ae5e73732c3aecb23370e4f5f chore(deps): update module golang.org/x/crypto to v0.9.0
    https://github.com/utkuozdemir/pv-migrate/commit/011c753ca40001acfa11c353c2f65c3e9199f27f chore(deps): update module helm.sh/helm/v3 to v3.11.2
    https://github.com/utkuozdemir/pv-migrate/commit/f5103784f518fea0be927f1d2335ca816b79386a chore(deps): update module helm.sh/helm/v3 to v3.11.3
    https://github.com/utkuozdemir/pv-migrate/commit/0e5fe5674df7314b00dc0eeb0250e61ed8e7021b chore(deps): update module helm.sh/helm/v3 to v3.12.0
    https://github.com/utkuozdemir/pv-migrate/commit/7066a84e687f5cf74ac33c9f5331f7a48ff01295 chore(deps): update module helm.sh/helm/v3 to v3.12.2
    https://github.com/utkuozdemir/pv-migrate/commit/c8b822424f7c2a019627b3d8dc31394a11bbff8f chore(deps): update rajatjindal/krew-release-bot action to v0.0.46
    https://github.com/utkuozdemir/pv-migrate/commit/e9db021c3087219a51092718df736680a7a1f439 feat: support for hostname-based LB (https://github.com/utkuozdemir/pv-migrate/pull/230)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/244097
base-commit: fe97ac0523e32038b9ff1d9b521ea309fc789739
