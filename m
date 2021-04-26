From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] llvmPackages_git: init at 12.0.0
Date: Mon, 26 Apr 2021 19:50:54 +0000
Message-ID: <120780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120780
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The purpose of this package is to continuously improve the LLVM packaging in Nixpkgs without causing a lot of rebuilds and provide more recent LLVM builds for users. For more details see: https://github.com/NixOS/nixpkgs/issues/114828
```
$ nix-build -A llvmPackages_git
/nix/store/43rydlkccryd5qimyhzcd770p77xa9y9-llvm-binutils-12.0.0
/nix/store/ai182d04qkq6v9inf7qlxfx3y9yjyi2m-clang-wrapper-12.0.0
/nix/store/qy5pvnfi4lbpzaqb6yvf19id6mdbj1rr-clang-manpages-12.0.0
/nix/store/11ycphkxb283ckyv7wi4dsac12ndzvvm-clang-12.0.0
/nix/store/l8zi1amkzzyv86rizx6mhpjdxdhg078k-compiler-rt-12.0.0
/nix/store/yk3382ljb3na18zfix91yr4a52j829h4-clang-12.0.0-lib
/nix/store/n8maaw1i8fndn753h3kxd2hzj3dvg1k6-libcxx-12.0.0
/nix/store/ymmwrcsm85jwihw2dr1dp2jhszdh83ib-clang-wrapper-12.0.0
/nix/store/mr8id74d4pwx561j2x91a6q21ahcfixf-stdenv-linux
/nix/store/y440kbmbppwjw807a0mzp887dr950cak-libcxxabi-12.0.0
/nix/store/bxggsaya2cwsyn5jjqa8g920pka5kb1q-libunwind-12.0.0
/nix/store/xg9a207gb8x3k94rljms32avs74j9km9-lld-12.0.0
/nix/store/y2kmhk05mdbnlilg8h6v7kh7aivc927c-clang-wrapper-12.0.0
/nix/store/2q5gjziz0ypnfmymi40w5kxyzbhwx550-clang-wrapper-12.0.0
/nix/store/w8x2gm41n4pwfmjqn001q2p9b3as334s-clang-wrapper-12.0.0
/nix/store/6pfn9bjvj6zql78xdm7n91vh52jsalf5-clang-wrapper-12.0.0
/nix/store/6hdjs3s2cf344rs31p3rjvzlz9kdnqvk-lldb-12.0.0
/nix/store/wkzrmqg19r1360kgh95kz4gwqwa00w9m-llvm-12.0.0
/nix/store/nrf24399h429ms4bg9akgvips2blss2j-openmp-12.0.0
/nix/store/4kcqsxngfk03j0097zmv788zwcsjjd7c-stdenv-linux
```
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120780
base-commit: 4241512688bd75a5f0755fb38d22c3003754b5f7
