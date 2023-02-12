From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `radicle-cli-0.6.1`
Date: Sun, 12 Feb 2023 15:50:18 +0000
Message-ID: <216013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216013
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Build `radicle-cli-0.6.1`.

### Build log

```console
[user@system:~]$ sudo nixos-rebuild switch -v --flake .
$ nix --extra-experimental-features nix-command flakes build --out-link /tmp/nixos-rebuild.4ykj7F/nixos-rebuild .#nixosConfigurations."laptop".config.system.build.nixos-rebuild -v
warning: Git tree '/home/paveloom/Repositories/paveloom/dotfiles' is dirty
$ exec /nix/store/wlq4dgqspz9n5xcdm5sx45g2119hyxc3-nixos-rebuild/bin/nixos-rebuild switch -v --flake .
building the system configuration...
Building in flake mode.
$ nix --extra-experimental-features nix-command flakes build .#nixosConfigurations."laptop".config.system.build.toplevel -v --out-link /tmp/nixos-rebuild.DIG6zK/result
warning: Git tree '/home/paveloom/Repositories/paveloom/dotfiles' is dirty
these 12 derivations will be built:
  /nix/store/6035jcv7g327gyhvfckjm5sx0r4mmpgz-asciidoctor-2.0.18.drv
  /nix/store/wxbf7wsnp6hjbx4kn4j69lkkk0vx27gr-asciidoctor-2.0.18.drv
  /nix/store/3vchhh6ya6kjl48d92awm13a0kps6mc0-radicle-cli-0.6.1.drv
  /nix/store/6jai635jk70jd1rvkwiig30wdh1vr4bl-home-manager-path.drv
  /nix/store/0n85ilp5cvq2fqbi83pqqyw14fi0n0zm-hm_fontconfigconf.d10hmfonts.conf.drv
  /nix/store/gyrqzcd32iykrk0may2dwr1152083sz8-home-manager-files.drv
  /nix/store/yyvbl97ia1sv6wp2w7rxc61691ych6gj-home-manager-generation.drv
  /nix/store/wlnfdv6rp2bcdywcj67w9xz9s68b1ki6-unit-home-manager-paveloom.service.drv
  /nix/store/62bqbqnakmhxmmikv49vq6mirmrnbpxg-system-units.drv
  /nix/store/rwgn2693bmgdarina0wkysyj0s44bsxx-user-environment.drv
  /nix/store/dv7k380pmav89727hwkpc879p19wwvw1-etc.drv
  /nix/store/p5mr65xyq138a2szvrzs428k8cv7lyp0-nixos-system-laptop-23.05.20230203.0699920.drv
these 46 paths will be fetched (317.39 MiB download, 1638.62 MiB unpacked):
  /nix/store/0pifhq6l9ax9zpdss10ndw68mm07cgp5-ruby3.1.2-concurrent-ruby-1.1.10
  /nix/store/10m77xgjya2674lbjl882h2a7nkls430-llvm-14.0.6
  /nix/store/19a8k63gdkihn1ifm0sin2nkw2nliqx7-libpfm-4.12.0
  /nix/store/3l7g4icg771linmnlddn9m03lbww24sz-llvm-14.0.6-lib
  /nix/store/3qfl0hyg5rjljsmm2dh799fd73pm6076-ruby3.1.2-afm-0.2.2
  /nix/store/3yfs41f4b60jya2gk6xikx4s97zsxjr0-stdenv-linux
  /nix/store/5hahvz5xdvb4y7ggh05v657a7z82pkvf-ruby3.1.2-Ascii85-1.1.0
  /nix/store/6l8yqfwgnagvi9m8w1alnzbm98fb280v-rhash-1.4.3
  /nix/store/7l43rcnz9mv24h5mvld7j94g78byf0qw-ruby3.1.2-pdf-reader-2.10.0
  /nix/store/91inqf4np32q02gzma2p5mgbi4rpx2vx-cmake-3.24.3
  /nix/store/9vxhfghhxprs36xkvpyq2vrvapbp56a7-rustc-1.66.1
  /nix/store/a79x5y390ysqy9skfjhqs63n36381ya3-ruby3.1.2-polyglot-0.3.5
  /nix/store/bh6ryxm1v76ka5riz956jpb757q05a0v-curl-7.87.0
  /nix/store/bpxx6bkvmcc2qsgna9kipib420vjdgdk-ruby3.1.2-treetop-1.6.11
  /nix/store/drf96zrxhsxwx496271075myakqzq2gg-ruby3.1.2-coderay-1.1.3
  /nix/store/f527hvvxaailj2hg2kcakblgy4vr4r1z-cargo-setup-hook.sh
  /nix/store/fa0knwhzfkvdq9xkkdj6ghkqnjkvdsgs-ruby3.1.2-prawn-templates-0.1.2
  /nix/store/fc8gm1wj72da1dr1j0a8zzxfry5nc2hs-ruby3.1.2-pygments.rb-2.3.0
  /nix/store/ffag47kpw1z7668jnm4138ba48dcxi3g-install-shell-files
  /nix/store/g7z994p16v096ryq0ic1jmgywcylhq40-ncurses-6.4-dev
  /nix/store/hiprh120fdqp0c0py21i0y2ljyky9wy5-source
  /nix/store/i9n4pwks3wwys26sk3pjy1ac9bq19gj4-radicle-cli-0.6.1-vendor.tar.gz
  /nix/store/ipl5qz5d4chb5izbjpdm7z2psy0qbydc-ruby3.1.2-asciidoctor-pdf-2.3.2
  /nix/store/ix8z9a2myx1glw2cw09cf33b2nlj9946-ruby3.1.2-addressable-2.8.1
  /nix/store/jhp24znpg685acckmam2pqir8h2rr100-cargo-install-hook.sh
  /nix/store/kik90fazzanhhl2rdnjkw4hk921kvbg3-ruby3.1.2-rexml-3.2.5
  /nix/store/kszbkv87hxziyawi7qv92cfng8n5hnp2-llvm-14.0.6-dev
  /nix/store/lw7z7w0sq5j5bq8c17q1sjxx3zywq2bp-ruby3.1.2-css_parser-1.12.0
  /nix/store/mhs73q2wvmbgh5zdzxinffx8jrhwmsmz-gemfile-and-lockfile
  /nix/store/mrwzjrpjbsmgazwy7jmyxj6knr116qbl-ruby3.1.2-prawn-table-0.2.2
  /nix/store/nc04nlidxbnm7ddzdiya5vnrrn8h4dvn-ruby3.1.2-pdf-core-0.9.0
  /nix/store/nn6xpkk1p862aykfgnrwaplibrz3a2j1-ruby3.1.2-hashery-2.1.2
  /nix/store/p34fnsani68vj2yhh6jy1zib0ixg9n7y-ruby3.1.2-prawn-icon-3.0.0
  /nix/store/qp0vvgdbwlgs5h6zny69zcf9wbwgs26f-ruby3.1.2-ruby-rc4-0.1.5
  /nix/store/rap5w15hxz58x7i74wa1pnkmhxgdllq5-ruby3.1.2-prawn-svg-0.32.0
  /nix/store/s076my49wnr7mqxfn4sdz9v1m90z4zhh-cargo-check-hook.sh
  /nix/store/s5wrj6g34xrsqkbnwza4zagrkhdndwa9-ruby3.1.2-public_suffix-5.0.0
  /nix/store/vf8gr4vxmj0qni1iksh45r0v1rxqc14x-bundler-2.4.6
  /nix/store/w1dynhagx97vsszd0q64lz1qxhn6zln2-ruby3.1.2-rouge-4.0.0
  /nix/store/y99xlaf57haasbmd543c23q0x7dcxqm2-ruby-3.1.2
  /nix/store/yga9pp0ir4g74p6fv37500pi1jif9gkb-cargo-1.66.1
  /nix/store/yk79wbbcv7sbjmw6wwqb53ffns9lf303-ruby3.1.2-matrix-0.4.2
  /nix/store/yqqv0awxrhf5b0z1q8q0maiy73z9q1dn-ruby3.1.2-asciidoctor-2.0.18
  /nix/store/yvy0djk3wc54m3q9yf4fsinmcmm7krnb-cargo-build-hook.sh
  /nix/store/zm3gfpgzpk87iidhbk7iajcwvc0hcg5l-ruby3.1.2-ttfunk-1.7.0
  /nix/store/znl0ssbdhcwax2p3c9jxwcizdza4vd5j-ruby3.1.2-prawn-2.4.0
copying path '/nix/store/jhp24znpg685acckmam2pqir8h2rr100-cargo-install-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/ffag47kpw1z7668jnm4138ba48dcxi3g-install-shell-files' from 'https://cache.nixos.org'...
copying path '/nix/store/i9n4pwks3wwys26sk3pjy1ac9bq19gj4-radicle-cli-0.6.1-vendor.tar.gz' from 'https://cache.nixos.org'...
copying path '/nix/store/hiprh120fdqp0c0py21i0y2ljyky9wy5-source' from 'https://cache.nixos.org'...
copying path '/nix/store/f527hvvxaailj2hg2kcakblgy4vr4r1z-cargo-setup-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/mhs73q2wvmbgh5zdzxinffx8jrhwmsmz-gemfile-and-lockfile' from 'https://cache.nixos.org'...
copying path '/nix/store/3qfl0hyg5rjljsmm2dh799fd73pm6076-ruby3.1.2-afm-0.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/nn6xpkk1p862aykfgnrwaplibrz3a2j1-ruby3.1.2-hashery-2.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/0pifhq6l9ax9zpdss10ndw68mm07cgp5-ruby3.1.2-concurrent-ruby-1.1.10' from 'https://cache.nixos.org'...
copying path '/nix/store/yk79wbbcv7sbjmw6wwqb53ffns9lf303-ruby3.1.2-matrix-0.4.2' from 'https://cache.nixos.org'...
copying path '/nix/store/nc04nlidxbnm7ddzdiya5vnrrn8h4dvn-ruby3.1.2-pdf-core-0.9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/a79x5y390ysqy9skfjhqs63n36381ya3-ruby3.1.2-polyglot-0.3.5' from 'https://cache.nixos.org'...
copying path '/nix/store/kik90fazzanhhl2rdnjkw4hk921kvbg3-ruby3.1.2-rexml-3.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/3yfs41f4b60jya2gk6xikx4s97zsxjr0-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/zm3gfpgzpk87iidhbk7iajcwvc0hcg5l-ruby3.1.2-ttfunk-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bh6ryxm1v76ka5riz956jpb757q05a0v-curl-7.87.0' from 'https://cache.nixos.org'...
copying path '/nix/store/19a8k63gdkihn1ifm0sin2nkw2nliqx7-libpfm-4.12.0' from 'https://cache.nixos.org'...
copying path '/nix/store/3l7g4icg771linmnlddn9m03lbww24sz-llvm-14.0.6-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/g7z994p16v096ryq0ic1jmgywcylhq40-ncurses-6.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/6l8yqfwgnagvi9m8w1alnzbm98fb280v-rhash-1.4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/y99xlaf57haasbmd543c23q0x7dcxqm2-ruby-3.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/znl0ssbdhcwax2p3c9jxwcizdza4vd5j-ruby3.1.2-prawn-2.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/91inqf4np32q02gzma2p5mgbi4rpx2vx-cmake-3.24.3' from 'https://cache.nixos.org'...
copying path '/nix/store/p34fnsani68vj2yhh6jy1zib0ixg9n7y-ruby3.1.2-prawn-icon-3.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mrwzjrpjbsmgazwy7jmyxj6knr116qbl-ruby3.1.2-prawn-table-0.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/vf8gr4vxmj0qni1iksh45r0v1rxqc14x-bundler-2.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/5hahvz5xdvb4y7ggh05v657a7z82pkvf-ruby3.1.2-Ascii85-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yqqv0awxrhf5b0z1q8q0maiy73z9q1dn-ruby3.1.2-asciidoctor-2.0.18' from 'https://cache.nixos.org'...
copying path '/nix/store/drf96zrxhsxwx496271075myakqzq2gg-ruby3.1.2-coderay-1.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/s5wrj6g34xrsqkbnwza4zagrkhdndwa9-ruby3.1.2-public_suffix-5.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/fc8gm1wj72da1dr1j0a8zzxfry5nc2hs-ruby3.1.2-pygments.rb-2.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/w1dynhagx97vsszd0q64lz1qxhn6zln2-ruby3.1.2-rouge-4.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qp0vvgdbwlgs5h6zny69zcf9wbwgs26f-ruby3.1.2-ruby-rc4-0.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/bpxx6bkvmcc2qsgna9kipib420vjdgdk-ruby3.1.2-treetop-1.6.11' from 'https://cache.nixos.org'...
copying path '/nix/store/7l43rcnz9mv24h5mvld7j94g78byf0qw-ruby3.1.2-pdf-reader-2.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ix8z9a2myx1glw2cw09cf33b2nlj9946-ruby3.1.2-addressable-2.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/fa0knwhzfkvdq9xkkdj6ghkqnjkvdsgs-ruby3.1.2-prawn-templates-0.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/lw7z7w0sq5j5bq8c17q1sjxx3zywq2bp-ruby3.1.2-css_parser-1.12.0' from 'https://cache.nixos.org'...
copying path '/nix/store/rap5w15hxz58x7i74wa1pnkmhxgdllq5-ruby3.1.2-prawn-svg-0.32.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ipl5qz5d4chb5izbjpdm7z2psy0qbydc-ruby3.1.2-asciidoctor-pdf-2.3.2' from 'https://cache.nixos.org'...
building '/nix/store/6035jcv7g327gyhvfckjm5sx0r4mmpgz-asciidoctor-2.0.18.drv'...
building '/nix/store/wxbf7wsnp6hjbx4kn4j69lkkk0vx27gr-asciidoctor-2.0.18.drv'...
copying path '/nix/store/10m77xgjya2674lbjl882h2a7nkls430-llvm-14.0.6' from 'https://cache.nixos.org'...
copying path '/nix/store/kszbkv87hxziyawi7qv92cfng8n5hnp2-llvm-14.0.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9vxhfghhxprs36xkvpyq2vrvapbp56a7-rustc-1.66.1' from 'https://cache.nixos.org'...
copying path '/nix/store/yga9pp0ir4g74p6fv37500pi1jif9gkb-cargo-1.66.1' from 'https://cache.nixos.org'...
copying path '/nix/store/s076my49wnr7mqxfn4sdz9v1m90z4zhh-cargo-check-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/yvy0djk3wc54m3q9yf4fsinmcmm7krnb-cargo-build-hook.sh' from 'https://cache.nixos.org'...
building '/nix/store/3vchhh6ya6kjl48d92awm13a0kps6mc0-radicle-cli-0.6.1.drv'...
error: builder for '/nix/store/3vchhh6ya6kjl48d92awm13a0kps6mc0-radicle-cli-0.6.1.drv' failed with exit code 101;
       last 10 log lines:
       > thread 'main' panicked at 'assertion failed: status?.success()', tests/cli.rs:24:9
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     auth::can_be_initialized
       >
       > test result: FAILED. 3 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.13s
       >
       > error: test failed, to rerun pass `--test cli`
       For full logs, run 'nix log /nix/store/3vchhh6ya6kjl48d92awm13a0kps6mc0-radicle-cli-0.6.1.drv'.
error: 1 dependencies of derivation '/nix/store/6jai635jk70jd1rvkwiig30wdh1vr4bl-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yyvbl97ia1sv6wp2w7rxc61691ych6gj-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rwgn2693bmgdarina0wkysyj0s44bsxx-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dv7k380pmav89727hwkpc879p19wwvw1-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p5mr65xyq138a2szvrzs428k8cv7lyp0-nixos-system-laptop-23.05.20230203.0699920.drv' failed to build
```

### Additional context

This issue has been reported in https://github.com/radicle-dev/radicle-cli/issues/84, but it was pointed out (by @0xnook) that the `nixpkgs` package's maintainer (@amesgen) solved it via starting `ssh-agent`. However, I still get the above error.  

### Notify maintainers

@amesgen

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.9, NixOS, 23.05 (Stoat), 23.05.20230203.0699920`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216013
