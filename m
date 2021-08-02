From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build any nodePackages_latest package: ENOTCACHED
Date: Mon, 02 Aug 2021 21:10:19 +0000
Message-ID: <132456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132456
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Building/installation of (seemingly) any `nodePackages_latest` package fails with an `ENOTCACHED` error.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Attempt to build a `nodePackagest_latest` package, e.g. `nix-build -A nodePackages_latest.svgo`

### Expected behavior
The package should build.

### Additional context
I am trying to build on `master`. `nodePackages` (non-`_latest`) work fine.

Expand for full svgo build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
@nix { "action": "setPhase", "phase": "installPhase" }
installing
unpacking source archive /nix/store/ay1bcf71xf4631xd649m0r2kwnj4kb5d-sloc-0.2.1.tgz
unpacking source archive /nix/store/bgk9c0c5l3x0xq51p13rh84i615wq36j-arr-diff-4.0.0.tgz
unpacking source archive /nix/store/4dwai7g0z460qmlvb6j1s5nnzpnrr6g8-arr-flatten-1.1.0.tgz
unpacking source archive /nix/store/6wd90dpa267fk7ykgzjf7x8xwvi0n0ch-arr-union-3.1.0.tgz
unpacking source archive /nix/store/hq1lxyyhdfbk255nnfnxi423695vlnbz-array-unique-0.3.2.tgz
unpacking source archive /nix/store/f53rbhi2q1gnhy87683wmb735m899xva-assign-symbols-1.0.0.tgz
unpacking source archive /nix/store/psnrjyh8xaaanbd2sy88af8ai0zmil3l-async-2.1.5.tgz
unpacking source archive /nix/store/f8zax6azfb1varp7hlqpg1c660bcbd73-atob-2.1.2.tgz
unpacking source archive /nix/store/2m0a2ndp7qmvpfvqh32v0ck4m8g7fwg3-base-0.11.2.tgz
unpacking source archive /nix/store/snx7isj4kkqbkcayhnagmwfrl6ds4ywj-define-property-1.0.0.tgz
unpacking source archive /nix/store/mj8lv11zb2yk6d45m0bqf032zmz8fkd4-braces-2.3.2.tgz
unpacking source archive /nix/store/aj629667z1iplzia8a21srcqcl2ngw57-extend-shallow-2.0.1.tgz
unpacking source archive /nix/store/q36bsrnpp73ldcgqchm4gbyq9azf486y-cache-base-1.0.1.tgz
unpacking source archive /nix/store/q1yy192nxns2dgj4gw478yid3lr7r8qw-class-utils-0.3.6.tgz
unpacking source archive /nix/store/f13s5dfl0dpnw199f73sp92snhd0m4y2-define-property-0.2.5.tgz
unpacking source archive /nix/store/0y1k2ijz2zl37wyf59l2nbiid48yizcz-is-accessor-descriptor-0.1.6.tgz
unpacking source archive /nix/store/qzyzkhzi41h719dgsf2pyd6f6abzxrii-kind-of-3.2.2.tgz
unpacking source archive /nix/store/q3knxv2zzbflx23jvh2iwjkbai5769x5-is-data-descriptor-0.1.4.tgz
unpacking source archive /nix/store/qzyzkhzi41h719dgsf2pyd6f6abzxrii-kind-of-3.2.2.tgz
unpacking source archive /nix/store/dgdm8q03x6rpsmyd166yjdfrvrq09q4h-is-descriptor-0.1.6.tgz
unpacking source archive /nix/store/yp6ciididizmrslxjpg2w8f5ngnyx81s-kind-of-5.1.0.tgz
unpacking source archive /nix/store/12g49ld2h2bfrdf35y5fmh2il96ywffj-cli-table-0.3.6.tgz
unpacking source archive /nix/store/gilx50rwrjiahwsj96pk8pgmjw20lnn2-collection-visit-1.0.0.tgz
unpacking source archive /nix/store/qwmb90rw6q9ifi5c93yn4smg1kb9mrsy-colors-1.0.3.tgz
unpacking source archive /nix/store/vj8185bx1110c2lg3z0fs124ikp65dg1-commander-2.9.0.tgz
unpacking source archive /nix/store/kn9nw3mkgdhsq715xpaivviclb9iyw66-component-emitter-1.3.0.tgz
unpacking source archive /nix/store/7k5n5nafb68hb81fqdp0fs1ydsn9gxri-copy-descriptor-0.1.1.tgz
unpacking source archive /nix/store/1im5r97nmkjzvy0d9yavg8pqjmva0a4k-core-util-is-1.0.2.tgz
unpacking source archive /nix/store/c87mxz88kja781hbmb4ap2fkzmmdhh3f-debug-2.6.9.tgz
unpacking source archive /nix/store/d75g3gi97mnfzyfzsh5kyffcbrh5qy94-decode-uri-component-0.2.0.tgz
unpacking source archive /nix/store/0di34pavvsk0naa03ll387va3573fbm1-define-property-2.0.2.tgz
unpacking source archive /nix/store/a99wl0w41fhbj2y4sbppkl1020r6hfj2-expand-brackets-2.1.4.tgz
unpacking source archive /nix/store/f13s5dfl0dpnw199f73sp92snhd0m4y2-define-property-0.2.5.tgz
unpacking source archive /nix/store/aj629667z1iplzia8a21srcqcl2ngw57-extend-shallow-2.0.1.tgz
unpacking source archive /nix/store/0y1k2ijz2zl37wyf59l2nbiid48yizcz-is-accessor-descriptor-0.1.6.tgz
unpacking source archive /nix/store/qzyzkhzi41h719dgsf2pyd6f6abzxrii-kind-of-3.2.2.tgz
unpacking source archive /nix/store/q3knxv2zzbflx23jvh2iwjkbai5769x5-is-data-descriptor-0.1.4.tgz
unpacking source archive /nix/store/qzyzkhzi41h719dgsf2pyd6f6abzxrii-kind-of-3.2.2.tgz
unpacking source archive /nix/store/dgdm8q03x6rpsmyd166yjdfrvrq09q4h-is-descriptor-0.1.6.tgz
unpacking source archive /nix/store/yp6ciididizmrslxjpg2w8f5ngnyx81s-kind-of-5.1.0.tgz
unpacking source archive /nix/store/4dhvdx287pbv4bpmz3m9va9adi8pfvbg-extend-shallow-3.0.2.tgz
unpacking source archive /nix/store/1fp3iyl6sh0ychqcm286awj4pyrh7vmn-is-extendable-1.0.1.tgz
unpacking source archive /nix/store/5maqd5hv8dzrpvvmvkwk7dgmznhqlqmw-extglob-2.0.4.tgz
unpacking source archive /nix/store/snx7isj4kkqbkcayhnagmwfrl6ds4ywj-define-property-1.0.0.tgz
unpacking source archive /nix/store/aj629667z1iplzia8a21srcqcl2ngw57-extend-shallow-2.0.1.tgz
unpacking source archive /nix/store/7lwsngvswck1p29bmlvah0mmqbknfb8z-fill-range-4.0.0.tgz
unpacking source archive /nix/store/aj629667z1iplzia8a21srcqcl2ngw57-extend-shallow-2.0.1.tgz
unpacking source archive /nix/store/8myh064crxqjns9dgriygncj541gdvjv-for-in-1.0.2.tgz
unpacking source archive /nix/store/y8jr2walk5s73x4d8jafcl8w8zq5scld-fragment-cache-0.2.1.tgz
unpacking source archive /nix/store/05k5qmq3r9rzvgx0wfajr1x0nbxv20vc-get-value-2.0.6.tgz
unpacking source archive /nix/store/ql97d8l4066x5pciaw45h77clfq00lcv-graceful-fs-4.2.6.tgz
unpacking source archive /nix/store/b5mk6r8hqwqwi0kpq9d0zs8xcy7410gr-graceful-readlink-1.0.1.tgz
unpacking source archive /nix/store/d060ryyx2f2hlc36vhigm9slykjfg9ln-has-value-1.0.0.tgz
unpacking source archive /nix/store/4jjnl7na69c2l14159g6lspbczywx30y-has-values-1.0.0.tgz
unpacking source archive /nix/store/znz0c1ra8brxgj30gp7ah68s75a3a203-kind-of-4.0.0.tgz
unpacking source archive /nix/store/azvzr4mg5gc3av5b7jr3wzs20ldjrkxz-inherits-2.0.4.tgz
unpacking source archive /nix/store/g2hdvmmj0ffpm8i9bis53hdybwp4g5vg-is-accessor-descriptor-1.0.0.tgz
unpacking source archive /nix/store/011f5148hdsm6yznj4rl30j4jhzlhrb6-is-buffer-1.1.6.tgz
unpacking source archive /nix/store/kis6mxim2cmqrksi1x6v8g1dwzv487a1-is-data-descriptor-1.0.0.tgz
unpacking source archive /nix/store/pcgck1nxqmbh44z2wnynhmvdm1x5sw04-is-descriptor-1.0.2.tgz
unpacking source archive /nix/store/d40566q1li9wdd2jskwhkn4l9yfraqs7-is-extendable-0.1.1.tgz
unpacking source archive /nix/store/x6jjyr3x5x6wsarqcdbrfwsnpjb0p74b-is-number-3.0.0.tgz
unpacking source archive /nix/store/qzyzkhzi41h719dgsf2pyd6f6abzxrii-kind-of-3.2.2.tgz
unpacking source archive /nix/store/mym3xfamsi2xhps48zaxa22wp8rz16zz-is-plain-object-2.0.4.tgz
unpacking source archive /nix/store/gaf6dhdrfkwjp826bjskv5i9xd3rbrpy-is-windows-1.0.2.tgz
unpacking source archive /nix/store/mxcs504nxhjx3hyjb63z0cfswh85r5k9-isarray-1.0.0.tgz
unpacking source archive /nix/store/gnygqhc0hciz75mzm87z04va98fkk38l-isobject-3.0.1.tgz
unpacking source archive /nix/store/vx2x6iq6pxnhxhn13p9x5sj2sqkgm16y-kind-of-6.0.3.tgz
unpacking source archive /nix/store/ri6ly9bl2nx3p9450n85f6rd4vwpd0ni-lodash-4.17.21.tgz
unpacking source archive /nix/store/zqqyjq9jpxhwx003kim6l9dp7mz8krjg-map-cache-0.2.2.tgz
unpacking source archive /nix/store/cb1wsdkxjwbr76kyppihafxkgpf54bfd-map-visit-1.0.0.tgz
unpacking source archive /nix/store/c9qmmzzi13nhj0zbn00v1kbnngyshk3g-micromatch-3.1.10.tgz
unpacking source archive /nix/store/myw6ykgxfnhvl8kdcjhh9yzhcldnn0pz-mixin-deep-1.3.2.tgz
unpacking source archive /nix/store/1fp3iyl6sh0ychqcm286awj4pyrh7vmn-is-extendable-1.0.1.tgz
unpacking source archive /nix/store/j0bd0bp0r25dlyrlbbi81m702vczzbd4-ms-2.0.0.tgz
unpacking source archive /nix/store/zy9iwshs509235lh5v51384vgm1n7rxj-nanomatch-1.2.13.tgz
unpacking source archive /nix/store/knsvqhmffpdj649z2fmq5bqx5lf4hfph-object-copy-0.1.0.tgz
unpacking source archive /nix/store/f13s5dfl0dpnw199f73sp92snhd0m4y2-define-property-0.2.5.tgz
unpacking source archive /nix/store/0y1k2ijz2zl37wyf59l2nbiid48yizcz-is-accessor-descriptor-0.1.6.tgz
unpacking source archive /nix/store/q3knxv2zzbflx23jvh2iwjkbai5769x5-is-data-descriptor-0.1.4.tgz
unpacking source archive /nix/store/dgdm8q03x6rpsmyd166yjdfrvrq09q4h-is-descriptor-0.1.6.tgz
unpacking source archive /nix/store/yp6ciididizmrslxjpg2w8f5ngnyx81s-kind-of-5.1.0.tgz
unpacking source archive /nix/store/qzyzkhzi41h719dgsf2pyd6f6abzxrii-kind-of-3.2.2.tgz
unpacking source archive /nix/store/cpx5pp70qx8609hlqzwynlfxj57zcgg0-object-visit-1.0.1.tgz
unpacking source archive /nix/store/a7z3xhbxyjdgn0r2xmwz33pkcp9ryg87-object.pick-1.3.0.tgz
unpacking source archive /nix/store/svgymh1s98m17cjd2chbwva0lq5nj4r1-pascalcase-0.1.1.tgz
unpacking source archive /nix/store/946smwrr7fhav7pa1d0jykchlmjmka29-posix-character-classes-0.1.1.tgz
unpacking source archive /nix/store/cqb735d0x1imja100fk540rjdks3gva1-process-nextick-args-2.0.1.tgz
unpacking source archive /nix/store/5par4h9y4c0ck9irv8hh3196m8w1n3nj-readable-stream-2.3.7.tgz
unpacking source archive /nix/store/s890z4xvhri70w3kssrwg2v8i87hvd9y-readdirp-2.2.1.tgz
unpacking source archive /nix/store/d9qygkxk0kfm04zvmg11nqzrp901z870-regex-not-1.0.2.tgz
unpacking source archive /nix/store/z6qr3mkslap2f1scg0lrs02jmbqzrnhk-repeat-element-1.1.4.tgz
unpacking source archive /nix/store/8v3vb9cisk7jpxirjj7g3yl9b9r7br9s-repeat-string-1.6.1.tgz
unpacking source archive /nix/store/5s4y9wawgckbj62rzxlifr15ly3jf8qh-resolve-url-0.2.1.tgz
unpacking source archive /nix/store/vl7c4dx9dbwmagjp332ybylls292kd44-ret-0.1.15.tgz
unpacking source archive /nix/store/aazscwmbmx7n91nx2rr118iq4a0a6h9v-safe-buffer-5.1.2.tgz
unpacking source archive /nix/store/w2cyj8h3fbaahjnsic4i5s4m1m3cx5bb-safe-regex-1.1.0.tgz
unpacking source archive /nix/store/hj7p7yvnn1663sl52lcahcr7nl1m8d7y-set-value-2.0.1.tgz
unpacking source archive /nix/store/aj629667z1iplzia8a21srcqcl2ngw57-extend-shallow-2.0.1.tgz
unpacking source archive /nix/store/hljswnl6z9ix9ly5x546d6qjia9wpp60-snapdragon-0.8.2.tgz
unpacking source archive /nix/store/f13s5dfl0dpnw199f73sp92snhd0m4y2-define-property-0.2.5.tgz
unpacking source archive /nix/store/aj629667z1iplzia8a21srcqcl2ngw57-extend-shallow-2.0.1.tgz
unpacking source archive /nix/store/0y1k2ijz2zl37wyf59l2nbiid48yizcz-is-accessor-descriptor-0.1.6.tgz
unpacking source archive /nix/store/qzyzkhzi41h719dgsf2pyd6f6abzxrii-kind-of-3.2.2.tgz
unpacking source archive /nix/store/q3knxv2zzbflx23jvh2iwjkbai5769x5-is-data-descriptor-0.1.4.tgz
unpacking source archive /nix/store/qzyzkhzi41h719dgsf2pyd6f6abzxrii-kind-of-3.2.2.tgz
unpacking source archive /nix/store/dgdm8q03x6rpsmyd166yjdfrvrq09q4h-is-descriptor-0.1.6.tgz
unpacking source archive /nix/store/yp6ciididizmrslxjpg2w8f5ngnyx81s-kind-of-5.1.0.tgz
unpacking source archive /nix/store/f5z033w9f95lhiy1vapa8a44mjgaj7d8-snapdragon-node-2.1.1.tgz
unpacking source archive /nix/store/snx7isj4kkqbkcayhnagmwfrl6ds4ywj-define-property-1.0.0.tgz
unpacking source archive /nix/store/9f8j0b9b9zvna19w9c2cb51qqy7nln0m-snapdragon-util-3.0.1.tgz
unpacking source archive /nix/store/qzyzkhzi41h719dgsf2pyd6f6abzxrii-kind-of-3.2.2.tgz
unpacking source archive /nix/store/dpacg0ppk26x8vwr7f68naszk7sidhq8-source-map-0.5.7.tgz
unpacking source archive /nix/store/0lfpkia96r7v6jcn187bn28lkgffcr5x-source-map-resolve-0.5.3.tgz
unpacking source archive /nix/store/3qv25pgx8ihj998bjjldi9jk0mg8c2ch-source-map-url-0.4.1.tgz
unpacking source archive /nix/store/a3vihfaa2ryci8p5v5y7dwyqgqghdxfd-split-string-3.1.0.tgz
unpacking source archive /nix/store/619dk008mxwmnwjp1kdx9rv8cmlp3z7l-static-extend-0.1.2.tgz
unpacking source archive /nix/store/f13s5dfl0dpnw199f73sp92snhd0m4y2-define-property-0.2.5.tgz
unpacking source archive /nix/store/0y1k2ijz2zl37wyf59l2nbiid48yizcz-is-accessor-descriptor-0.1.6.tgz
unpacking source archive /nix/store/qzyzkhzi41h719dgsf2pyd6f6abzxrii-kind-of-3.2.2.tgz
unpacking source archive /nix/store/q3knxv2zzbflx23jvh2iwjkbai5769x5-is-data-descriptor-0.1.4.tgz
unpacking source archive /nix/store/qzyzkhzi41h719dgsf2pyd6f6abzxrii-kind-of-3.2.2.tgz
unpacking source archive /nix/store/dgdm8q03x6rpsmyd166yjdfrvrq09q4h-is-descriptor-0.1.6.tgz
unpacking source archive /nix/store/yp6ciididizmrslxjpg2w8f5ngnyx81s-kind-of-5.1.0.tgz
unpacking source archive /nix/store/hkdfsf6gmzslax6v0izh15aw9s6kw2zm-string_decoder-1.1.1.tgz
unpacking source archive /nix/store/9q51lrizxa0llyy42iwsmgsrk90y8yis-to-object-path-0.3.0.tgz
unpacking source archive /nix/store/qzyzkhzi41h719dgsf2pyd6f6abzxrii-kind-of-3.2.2.tgz
unpacking source archive /nix/store/kr0cwrqxjdjx9zr98mv7q0di7dqnxlby-to-regex-3.0.2.tgz
unpacking source archive /nix/store/f201bdwdhwqnn6q94rcg1nh7ckkhd4ik-to-regex-range-2.1.1.tgz
unpacking source archive /nix/store/yim9jaglwfmy53sadvr7gs11am46mfzn-union-value-1.0.1.tgz
unpacking source archive /nix/store/srqc391azzqdpajsn5fvp2rg55agdllj-unset-value-1.0.0.tgz
unpacking source archive /nix/store/khavka4w753fg44cvhi3w3sa5ymvr4xy-has-value-0.3.1.tgz
unpacking source archive /nix/store/040g38rrj3w0x69b3almv5nn361clfz4-isobject-2.1.0.tgz
unpacking source archive /nix/store/idxplwcqv8j8fzfn20f93xh90d3169ni-has-values-0.1.4.tgz
unpacking source archive /nix/store/q49b2g88cml42b3zl7w3q099n9nq7dzv-urix-0.1.0.tgz
unpacking source archive /nix/store/shrjl7kvwg6hhxczbs45lzd4rhzakxy5-use-3.1.1.tgz
unpacking source archive /nix/store/35w0c1f0rw19x6p1b4b9lvbc3x23w8cs-util-deprecate-1.0.2.tgz
pinpointing versions of dependencies...
patching script interpreter paths in .
./sloc/bin/sloc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/bin/node"
No package-lock.json file found, reconstructing...
Adding metadata fields to: node_modules/arr-diff/package.json
Adding metadata fields to: node_modules/arr-flatten/package.json
Adding metadata fields to: node_modules/arr-union/package.json
Adding metadata fields to: node_modules/array-unique/package.json
Adding metadata fields to: node_modules/assign-symbols/package.json
Adding metadata fields to: node_modules/async/package.json
Adding metadata fields to: node_modules/atob/package.json
Adding metadata fields to: node_modules/base/package.json
Adding metadata fields to: node_modules/base/node_modules/define-property/package.json
Adding metadata fields to: node_modules/braces/package.json
Adding metadata fields to: node_modules/braces/node_modules/extend-shallow/package.json
Adding metadata fields to: node_modules/cache-base/package.json
Adding metadata fields to: node_modules/class-utils/package.json
Adding metadata fields to: node_modules/class-utils/node_modules/define-property/package.json
Adding metadata fields to: node_modules/class-utils/node_modules/is-accessor-descriptor/package.json
Adding metadata fields to: node_modules/class-utils/node_modules/is-accessor-descriptor/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/class-utils/node_modules/is-data-descriptor/package.json
Adding metadata fields to: node_modules/class-utils/node_modules/is-data-descriptor/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/class-utils/node_modules/is-descriptor/package.json
Adding metadata fields to: node_modules/class-utils/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/cli-table/package.json
Adding metadata fields to: node_modules/collection-visit/package.json
Adding metadata fields to: node_modules/colors/package.json
Adding metadata fields to: node_modules/commander/package.json
Adding metadata fields to: node_modules/component-emitter/package.json
Adding metadata fields to: node_modules/copy-descriptor/package.json
Adding metadata fields to: node_modules/core-util-is/package.json
Adding metadata fields to: node_modules/debug/package.json
Adding metadata fields to: node_modules/decode-uri-component/package.json
Adding metadata fields to: node_modules/define-property/package.json
Adding metadata fields to: node_modules/expand-brackets/package.json
Adding metadata fields to: node_modules/expand-brackets/node_modules/define-property/package.json
Adding metadata fields to: node_modules/expand-brackets/node_modules/extend-shallow/package.json
Adding metadata fields to: node_modules/expand-brackets/node_modules/is-accessor-descriptor/package.json
Adding metadata fields to: node_modules/expand-brackets/node_modules/is-accessor-descriptor/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/expand-brackets/node_modules/is-data-descriptor/package.json
Adding metadata fields to: node_modules/expand-brackets/node_modules/is-data-descriptor/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/expand-brackets/node_modules/is-descriptor/package.json
Adding metadata fields to: node_modules/expand-brackets/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/extend-shallow/package.json
Adding metadata fields to: node_modules/extend-shallow/node_modules/is-extendable/package.json
Adding metadata fields to: node_modules/extglob/package.json
Adding metadata fields to: node_modules/extglob/node_modules/define-property/package.json
Adding metadata fields to: node_modules/extglob/node_modules/extend-shallow/package.json
Adding metadata fields to: node_modules/fill-range/package.json
Adding metadata fields to: node_modules/fill-range/node_modules/extend-shallow/package.json
Adding metadata fields to: node_modules/for-in/package.json
Adding metadata fields to: node_modules/fragment-cache/package.json
Adding metadata fields to: node_modules/get-value/package.json
Adding metadata fields to: node_modules/graceful-fs/package.json
Adding metadata fields to: node_modules/graceful-readlink/package.json
Adding metadata fields to: node_modules/has-value/package.json
Adding metadata fields to: node_modules/has-values/package.json
Adding metadata fields to: node_modules/has-values/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/inherits/package.json
Adding metadata fields to: node_modules/is-accessor-descriptor/package.json
Adding metadata fields to: node_modules/is-buffer/package.json
Adding metadata fields to: node_modules/is-data-descriptor/package.json
Adding metadata fields to: node_modules/is-descriptor/package.json
Adding metadata fields to: node_modules/is-extendable/package.json
Adding metadata fields to: node_modules/is-number/package.json
Adding metadata fields to: node_modules/is-number/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/is-plain-object/package.json
Adding metadata fields to: node_modules/is-windows/package.json
Adding metadata fields to: node_modules/isarray/package.json
Adding metadata fields to: node_modules/isobject/package.json
Adding metadata fields to: node_modules/kind-of/package.json
Adding metadata fields to: node_modules/lodash/package.json
Adding metadata fields to: node_modules/map-cache/package.json
Adding metadata fields to: node_modules/map-visit/package.json
Adding metadata fields to: node_modules/micromatch/package.json
Adding metadata fields to: node_modules/mixin-deep/package.json
Adding metadata fields to: node_modules/mixin-deep/node_modules/is-extendable/package.json
Adding metadata fields to: node_modules/ms/package.json
Adding metadata fields to: node_modules/nanomatch/package.json
Adding metadata fields to: node_modules/object-copy/package.json
Adding metadata fields to: node_modules/object-copy/node_modules/define-property/package.json
Adding metadata fields to: node_modules/object-copy/node_modules/is-accessor-descriptor/package.json
Adding metadata fields to: node_modules/object-copy/node_modules/is-data-descriptor/package.json
Adding metadata fields to: node_modules/object-copy/node_modules/is-descriptor/package.json
Adding metadata fields to: node_modules/object-copy/node_modules/is-descriptor/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/object-copy/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/object-visit/package.json
Adding metadata fields to: node_modules/object.pick/package.json
Adding metadata fields to: node_modules/pascalcase/package.json
Adding metadata fields to: node_modules/posix-character-classes/package.json
Adding metadata fields to: node_modules/process-nextick-args/package.json
Adding metadata fields to: node_modules/readable-stream/package.json
Adding metadata fields to: node_modules/readdirp/package.json
Adding metadata fields to: node_modules/regex-not/package.json
Adding metadata fields to: node_modules/repeat-element/package.json
Adding metadata fields to: node_modules/repeat-string/package.json
Adding metadata fields to: node_modules/resolve-url/package.json
Adding metadata fields to: node_modules/ret/package.json
Adding metadata fields to: node_modules/safe-buffer/package.json
Adding metadata fields to: node_modules/safe-regex/package.json
Adding metadata fields to: node_modules/set-value/package.json
Adding metadata fields to: node_modules/set-value/node_modules/extend-shallow/package.json
Adding metadata fields to: node_modules/snapdragon/package.json
Adding metadata fields to: node_modules/snapdragon/node_modules/define-property/package.json
Adding metadata fields to: node_modules/snapdragon/node_modules/extend-shallow/package.json
Adding metadata fields to: node_modules/snapdragon/node_modules/is-accessor-descriptor/package.json
Adding metadata fields to: node_modules/snapdragon/node_modules/is-accessor-descriptor/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/snapdragon/node_modules/is-data-descriptor/package.json
Adding metadata fields to: node_modules/snapdragon/node_modules/is-data-descriptor/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/snapdragon/node_modules/is-descriptor/package.json
Adding metadata fields to: node_modules/snapdragon/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/snapdragon-node/package.json
Adding metadata fields to: node_modules/snapdragon-node/node_modules/define-property/package.json
Adding metadata fields to: node_modules/snapdragon-util/package.json
Adding metadata fields to: node_modules/snapdragon-util/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/source-map/package.json
Adding metadata fields to: node_modules/source-map-resolve/package.json
Adding metadata fields to: node_modules/source-map-url/package.json
Adding metadata fields to: node_modules/split-string/package.json
Adding metadata fields to: node_modules/static-extend/package.json
Adding metadata fields to: node_modules/static-extend/node_modules/define-property/package.json
Adding metadata fields to: node_modules/static-extend/node_modules/is-accessor-descriptor/package.json
Adding metadata fields to: node_modules/static-extend/node_modules/is-accessor-descriptor/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/static-extend/node_modules/is-data-descriptor/package.json
Adding metadata fields to: node_modules/static-extend/node_modules/is-data-descriptor/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/static-extend/node_modules/is-descriptor/package.json
Adding metadata fields to: node_modules/static-extend/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/string_decoder/package.json
Adding metadata fields to: node_modules/to-object-path/package.json
Adding metadata fields to: node_modules/to-object-path/node_modules/kind-of/package.json
Adding metadata fields to: node_modules/to-regex/package.json
Adding metadata fields to: node_modules/to-regex-range/package.json
Adding metadata fields to: node_modules/union-value/package.json
Adding metadata fields to: node_modules/unset-value/package.json
Adding metadata fields to: node_modules/unset-value/node_modules/has-value/package.json
Adding metadata fields to: node_modules/unset-value/node_modules/has-value/node_modules/isobject/package.json
Adding metadata fields to: node_modules/unset-value/node_modules/has-values/package.json
Adding metadata fields to: node_modules/urix/package.json
Adding metadata fields to: node_modules/use/package.json
Adding metadata fields to: node_modules/util-deprecate/package.json
rebuilt dependencies successfully
[?25l[[90m..................[0m] \ reify: [32;40mtiming[0m [35marborist:ctor[0m Completed in 3ms[0m[K
[[90m..................[0m] \ idealTree: [32;40mtiming[0m [35marborist:ctor[0m Completed in 3ms[0m[K

[K[?25h[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m 
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m The package-lock.json file was created with an old version of npm,
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m so supplemental metadata must be fetched from the registry.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m 
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m This is a one-time fix-up, please be patient...
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m 
[0m[?25l[[90m..................[0m] / idealTree:inflate:array-unique: [7msill[0m [35minflate[0m node_module[0m[K

[K[?25h[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/arr-diff failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for arr-diff@4.0.0 NotCachedError: request to https://registry.npmjs.org/arr-diff failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/arr-flatten failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for arr-flatten@1.1.0 NotCachedError: request to https://registry.npmjs.org/arr-flatten failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/arr-union failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for arr-union@3.1.0 NotCachedError: request to https://registry.npmjs.org/arr-union failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/array-unique failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for array-unique@0.3.2 NotCachedError: request to https://registry.npmjs.org/array-unique failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/assign-symbols failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for assign-symbols@1.0.0 NotCachedError: request to https://registry.npmjs.org/assign-symbols failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/async failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for async@2.1.5 NotCachedError: request to https://registry.npmjs.org/async failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/atob failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for atob@2.1.2 NotCachedError: request to https://registry.npmjs.org/atob failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/base failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for base@0.11.2 NotCachedError: request to https://registry.npmjs.org/base failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/define-property failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for define-property@1.0.0 NotCachedError: request to https://registry.npmjs.org/define-property failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/braces failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for braces@2.3.2 NotCachedError: request to https://registry.npmjs.org/braces failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/extend-shallow failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for extend-shallow@2.0.1 NotCachedError: request to https://registry.npmjs.org/extend-shallow failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[?25l[[7m           [27m[90m.......[0m] \ idealTree:inflate:class-utils/node_modules/is-accessor-d[0m[K

[K[?25h[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/cache-base failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for cache-base@1.0.1 NotCachedError: request to https://registry.npmjs.org/cache-base failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/class-utils failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for class-utils@0.3.6 NotCachedError: request to https://registry.npmjs.org/class-utils failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/define-property failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for define-property@0.2.5 NotCachedError: request to https://registry.npmjs.org/define-property failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/is-accessor-descriptor failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for is-accessor-descriptor@0.1.6 NotCachedError: request to https://registry.npmjs.org/is-accessor-descriptor failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/kind-of failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for kind-of@3.2.2 NotCachedError: request to https://registry.npmjs.org/kind-of failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/kind-of failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for kind-of@3.2.2 NotCachedError: request to https://registry.npmjs.org/kind-of failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/is-data-descriptor failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for is-data-descriptor@0.1.4 NotCachedError: request to https://registry.npmjs.org/is-data-descriptor failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/is-descriptor failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for is-descriptor@0.1.6 NotCachedError: request to https://registry.npmjs.org/is-descriptor failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[?25l[[7m             [27m[90m.....[0m] \ idealTree:inflate:colors: [7msill[0m [35minflate[0m node_modules/colo[0m[K

[K[?25h[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/kind-of failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for kind-of@5.1.0 NotCachedError: request to https://registry.npmjs.org/kind-of failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/cli-table failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for cli-table@0.3.6 NotCachedError: request to https://registry.npmjs.org/cli-table failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/collection-visit failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for collection-visit@1.0.0 NotCachedError: request to https://registry.npmjs.org/collection-visit failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/colors failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for colors@1.0.3 NotCachedError: request to https://registry.npmjs.org/colors failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/commander failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for commander@2.9.0 NotCachedError: request to https://registry.npmjs.org/commander failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/component-emitter failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for component-emitter@1.3.0 NotCachedError: request to https://registry.npmjs.org/component-emitter failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/copy-descriptor failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for copy-descriptor@0.1.1 NotCachedError: request to https://registry.npmjs.org/copy-descriptor failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/core-util-is failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for core-util-is@1.0.2 NotCachedError: request to https://registry.npmjs.org/core-util-is failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[?25l[[7m              [27m[90m....[0m] \ idealTree:inflate:expand-brackets: [7msill[0m [35minflate[0m node_mod[0m[K

[K[?25h[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/debug failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for debug@2.6.9 NotCachedError: request to https://registry.npmjs.org/debug failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/decode-uri-component failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for decode-uri-component@0.2.0 NotCachedError: request to https://registry.npmjs.org/decode-uri-component failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/define-property failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for define-property@2.0.2 NotCachedError: request to https://registry.npmjs.org/define-property failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/define-property failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for define-property@0.2.5 NotCachedError: request to https://registry.npmjs.org/define-property failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/expand-brackets failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for expand-brackets@2.1.4 NotCachedError: request to https://registry.npmjs.org/expand-brackets failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/extend-shallow failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for extend-shallow@2.0.1 NotCachedError: request to https://registry.npmjs.org/extend-shallow failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/is-accessor-descriptor failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for is-accessor-descriptor@0.1.6 NotCachedError: request to https://registry.npmjs.org/is-accessor-descriptor failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/kind-of failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for kind-of@3.2.2 NotCachedError: request to https://registry.npmjs.org/kind-of failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/kind-of failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for kind-of@3.2.2 NotCachedError: request to https://registry.npmjs.org/kind-of failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/is-data-descriptor failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for is-data-descriptor@0.1.4 NotCachedError: request to https://registry.npmjs.org/is-data-descriptor failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/is-descriptor failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for is-descriptor@0.1.6 NotCachedError: request to https://registry.npmjs.org/is-descriptor failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/kind-of failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for kind-of@5.1.0 NotCachedError: request to https://registry.npmjs.org/kind-of failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/extend-shallow failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for extend-shallow@3.0.2 NotCachedError: request to https://registry.npmjs.org/extend-shallow failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/is-extendable failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for is-extendable@1.0.1 NotCachedError: request to https://registry.npmjs.org/is-extendable failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[?25l[[7m               [27m[90m...[0m] \ idealTree:inflate:fill-range: [7msill[0m [35minflate[0m node_modules/[0m[K

[K[?25h[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/extglob failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for extglob@2.0.4 NotCachedError: request to https://registry.npmjs.org/extglob failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/define-property failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for define-property@1.0.0 NotCachedError: request to https://registry.npmjs.org/define-property failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/extend-shallow failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for extend-shallow@2.0.1 NotCachedError: request to https://registry.npmjs.org/extend-shallow failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/extend-shallow failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for extend-shallow@2.0.1 NotCachedError: request to https://registry.npmjs.org/extend-shallow failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/fill-range failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for fill-range@4.0.0 NotCachedError: request to https://registry.npmjs.org/fill-range failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/for-in failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for for-in@1.0.2 NotCachedError: request to https://registry.npmjs.org/for-in failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/fragment-cache failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for fragment-cache@0.2.1 NotCachedError: request to https://registry.npmjs.org/fragment-cache failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/get-value failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for get-value@2.0.6 NotCachedError: request to https://registry.npmjs.org/get-value failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9) {
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m   code: 'ENOTCACHED'
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m }
[0m[?25l[[7m                [27m[90m..[0m] \ idealTree:inflate:has-values: [7msill[0m [35minflate[0m node_modules/[0m[K

[K[?25h[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m Error: request to https://registry.npmjs.org/graceful-fs failed: cache mode is 'only-if-cached' but no cached response is available.
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at cacheFetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/cache/index.js:12:13)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async fetch (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/make-fetch-happen/lib/fetch.js:82:7)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m     at async Array.<anonymous> (/nix/store/qi5bsdy7pw5xrx5vinh7773hz0v7w2pd-nodejs-16.6.0/lib/node_modules/npm/node_modules/@npmcli/arborist/lib/arborist/build-ideal-tree.js:700:9)
[0m[37;40mnpm[0m [0m[30;43mWARN[0m [0m[35mold lockfile[0m  Could not fetch metadata for graceful-fs@4.2.6 NotCachedError: request to ht
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.14-zen1, NixOS, 21.05.20210727.d935d51 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.4pre20210707_02dd6bb`
 - channels(root): `"nixos-20.09.3332.d303eee16ce, nixos-unstable-21.05pre272380.f6b5bfdb470"`
 - channels(corin): `"nixpkgs-21.11pre305747.ab5b6828af2"`
 - nixpkgs: `/home/corin/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132456
