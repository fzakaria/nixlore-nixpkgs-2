From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Wed, 19 Jan 2022 15:29:05 +0000
Message-ID: <152626.c1016581728@nixpkgs.nixlore.dev>
In-Reply-To: <152626@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#issuecomment-1016581728
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to use `fetchFromGitHub`, and I get an error about not being able to find the `GOPATH`. I'm not familiar enough with `buildGoModule` or go in general to be able to fix this one.

unpacking 'https://github.com/nix-community/emacs-overlay/archive/master.tar.gz'...
these derivations will be built:
  /nix/store/ga5687srqs64ibvwsxmzifxrdrxx1iwz-source.drv
  /nix/store/ccb1hbbx5cfc2q08kk1dhvcq93i5qwn0-cockroach-21.2.4.drv
these paths will be fetched (129.40 MiB download, 589.05 MiB unpacked):
  /nix/store/024i1sj14fvrwc0clc3c2pygqbi1csad-rhash-1.4.2
  /nix/store/09p46l574659cb274igyi7s7r7xzicc7-install-shell-files
  /nix/store/0cywfss0l0711v3pxvfsagba554r6gay-bash-interactive-5.1-p12
  /nix/store/1sq250plvj582iicyc410iwrwgry1wha-perl5.34.0-Encode-Locale-1.05
  /nix/store/4my5m9zl0pk13d0ibphflq3mj3g0ya2i-util-linux-2.37.2-bin
  /nix/store/4nk1xb2mbjlkgn2z7jzbsn1wjk1jraxd-libcap-ng-0.8.2
  /nix/store/538abjapjskkwgh0shsg1jj0bcy6xi8g-xz-5.2.5-dev
  /nix/store/59vvfrgdz7qr28zhlxsymkgdk3k4dins-perl5.34.0-HTML-TagCloud-0.38
  /nix/store/5gqkfhr9whfw7y34zlx5ym2cw7lpgmzd-perl5.34.0-HTML-Parser-3.75
  /nix/store/650j8qkm37kw5yj6p5vm6zha9x7w8vmi-perl5.34.0-CGI-Fast-2.15
  /nix/store/7b83ibcsxmnp56xs8cvv08f1ywpn53rw-go-1.16.12
  /nix/store/7k0jknqjnihhg0lrxzys15ymxn06ilyp-zstd-1.5.0-bin
  /nix/store/7lzda8xh8byscdg2k0jwwk085341lsna-audit-2.8.5
  /nix/store/7y2frdc7sfn9k6cixs5fjfrvd7jpgsn3-perl5.34.0-FCGI-ProcManager-0.28
  /nix/store/8058l1pxir5vx4ww82m1l5190vf4vj1l-perl5.34.0-Test-RequiresInternet-0.05
  /nix/store/8d7740ms8mi9fhkfhbjliyzzzvlr1qq9-perl5.34.0-URI-5.05
  /nix/store/8fa60wf5y9z5vp0qwgayz5zyvkphz009-nghttp2-1.43.0-lib
  /nix/store/8gdz1yz9ng3gbs6ddpz8mgkn9rq1wd9f-git-2.34.1
  /nix/store/8mymbxbql5lkwy5darqhfar0sxka74f1-expat-2.4.1
  /nix/store/9vy9s4kx641g10s9340dsn5f0dffdwyh-libxml2-2.9.12
  /nix/store/a70bf0dfbklpg3py8hq174szxdf55vid-kbd-2.4.0
  /nix/store/azf6r83nbmj23r23sgkyvw5z9a6asyzg-kexec-tools-2.0.23
  /nix/store/bar71a8vy9cr9ydyq71y7dvzfpqxglxc-perl5.34.0-File-Listing-6.14
  /nix/store/bvi8x1dyr5176yiz7qzfm1xv69azhfx6-libfido2-1.8.0
  /nix/store/c1skrr1naciakl9diqqz1am7v7q71q8a-openssh-8.8p1
  /nix/store/c3vykan6w63zx3dr1pbjv8fyaidqmrqg-perl5.34.0-Test-Needs-0.002006
  /nix/store/cjzxv962yy7pszwk2h433zydah68yn4d-perl5.34.0-Try-Tiny-0.30
  /nix/store/cw4pcva6yanikjchnjrsqgaaj8dkw20r-zstd-1.5.0
  /nix/store/d05978bddilwywyjx3xhrzjiam5v0v0p-perl5.34.0-WWW-RobotRules-6.02
  /nix/store/dnvx4sa11z2d13jrl7sggc0iq1inhax4-curl-7.80.0
  /nix/store/fh0jqg9p3c0ad9iiz41a6dxf46273372-kmod-29
  /nix/store/ggqkxkqjn8hf7h1kgv5qz8lwas9i5z6k-nss-cacert-3.71
  /nix/store/gs7jc3gii4yshkp5af8b1bgmzcjm323l-perl5.34.0-HTTP-Negotiate-6.01
  /nix/store/h2y7lx264xcwbnzhmpsgbfpxcrm846ss-perl5.34.0-CGI-4.51
  /nix/store/hi71gw6srrkx9mdljmk5bb8sg2m9crrc-perl5.34.0-LWP-MediaTypes-6.04
  /nix/store/hsiixp3jk1c276xvqi6xpcri9b86k4qm-openssl-1.1.1l
  /nix/store/hyly4hjfxpj40anz5yyjqmkzi4bz20nj-libssh2-1.10.0
  /nix/store/j663m9rdlnmfc3gdjzvayxslqaa74sjj-perl5.34.0-Net-HTTP-6.19
  /nix/store/ji2ffvh650p2pabqj3y0crl29iv1jpix-perl5.34.0-libwww-perl-6.49
  /nix/store/jnn8cs1l205xqq33xpzpraiwin1szqha-keyutils-1.6.3-lib
  /nix/store/k23bxbf20iaa019pnpvyn32dribq0mmh-brotli-1.0.9-lib
  /nix/store/khilbv2w0ixj55clcpsjzpaq0l1bhh2j-autoconf-2.71
  /nix/store/kplfb61hq67x928gmib59drfqps7lz79-perl5.34.0-HTML-Tagset-3.20
  /nix/store/kv020p6sq83ijq04mia19dxy3x4hff8y-ncurses-6.2-man
  /nix/store/l22kn6ljd9hnq7y8vk333n963mg5fy6b-linux-pam-1.5.1
  /nix/store/lirvmv5wqv6hk27a0vlk460684ixkxmw-perl5.34.0-IO-HTML-1.004
  /nix/store/m282q0dpc5pg4hc6ian7xynn8y22bng9-libkrb5-1.18
  /nix/store/mhqi0nl41y3mrvzvqajn4n3xcb1pyzch-perl5.34.0-HTTP-Daemon-6.01
  /nix/store/mwlifc1nqw4aj3jxh3j9vg0wx8gxb9fl-libedit-20210714-3.1
  /nix/store/nds85bn3hvrm6kspw8i6vazydzy1ylbn-db-4.8.30
  /nix/store/nsi46cw8ac74lkszkjkaly5h8p6i43dw-remove-references-to
  /nix/store/pp60a4yd9bq1r09ijhnxyina31xwzmik-cmake-3.21.2
  /nix/store/qlc946cgm2imhncqa9d4h926nkcp5xws-perl5.34.0-Test-Fatal-0.016
  /nix/store/qyxdmik46470hzn5b4cs36hm2xfnnl4x-curl-7.80.0
  /nix/store/r417374f3l2l93chq3jijrisf2hnq6kg-perl-5.34.0
  /nix/store/rbrmcjppqwa6r818l6111403a2p4hs3b-util-linux-2.37.2-lib
  /nix/store/sbj5q601janhvsc4x76n6nyq85xrmpx3-perl5.34.0-HTTP-Cookies-6.09
  /nix/store/sdsx061j6bbsh1yrv7a29kg7s5dmqgar-perl5.34.0-HTTP-Date-6.05
  /nix/store/shv8hvhagfzpw7sm9a0qaxxgdvvngnzp-gettext-0.21
  /nix/store/ssb4zi8k9p8x0pdk115c0sqvfwlrqlqz-stdenv-linux
  /nix/store/syy1gcwq29nzh4x9rmvcf1fd3y955fib-readline-8.1p0
  /nix/store/vp3ccg1qa4486g8qgkjpvmjpi5p3yv5s-gnum4-1.4.19
  /nix/store/w3m8fjd8lchpv54sd4rvf6f5m5hg0dyy-libuv-1.42.0
  /nix/store/w3mclqjn3nrjcwvblsz5388d3iikvm39-perl5.34.0-TimeDate-2.33
  /nix/store/wabm2q2ygkrws3fzi32b1dm9f3a5bd5y-systemd-minimal-249.5
  /nix/store/xd1fp10xks3nsy3ly91xf64qp7av959v-which-2.21
  /nix/store/xd1vyg48narask35vcigflihgd259bdb-libcap-2.49-lib
  /nix/store/xhpxz5vng6x4fp56lfdm2sx2rkxi6sl8-libcbor-0.8.0
  /nix/store/xmcmv37fs5xjfd2cspnycldch2sb1nzm-perl5.34.0-HTTP-Message-6.26
  /nix/store/xs0n04x1aqdzp112g3j4aziwam0rndrl-libarchive-3.5.2-lib
  /nix/store/xsmcwlp1vgkbp8m9mbcyfsklb58xs6ak-libseccomp-2.5.2-lib
  /nix/store/y2frhh7g0wc3pz391izqpz3aan6472xb-shadow-4.8.1
  /nix/store/y6zs6pd2gala463bm0sspxig27m70yh0-perl5.34.0-FCGI-0.79
  /nix/store/y8q2rw1icw6pmbz2xx5pgrapk9m4xga0-ncurses-6.2-dev
  /nix/store/yv04xcf6ql069d9m6xy1wxl2kj3hkrw7-perl5.34.0-TermReadKey-2.38
copying path '/nix/store/09p46l574659cb274igyi7s7r7xzicc7-install-shell-files' from 'https://cache.nixos.org'...
copying path '/nix/store/kv020p6sq83ijq04mia19dxy3x4hff8y-ncurses-6.2-man' from 'https://cache.nixos.org'...
copying path '/nix/store/8mymbxbql5lkwy5darqhfar0sxka74f1-expat-2.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/nsi46cw8ac74lkszkjkaly5h8p6i43dw-remove-references-to' from 'https://cache.nixos.org'...
copying path '/nix/store/xd1fp10xks3nsy3ly91xf64qp7av959v-which-2.21' from 'https://cache.nixos.org'...
copying path '/nix/store/538abjapjskkwgh0shsg1jj0bcy6xi8g-xz-5.2.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vp3ccg1qa4486g8qgkjpvmjpi5p3yv5s-gnum4-1.4.19' from 'https://cache.nixos.org'...
copying path '/nix/store/w3m8fjd8lchpv54sd4rvf6f5m5hg0dyy-libuv-1.42.0' from 'https://cache.nixos.org'...
copying path '/nix/store/7lzda8xh8byscdg2k0jwwk085341lsna-audit-2.8.5' from 'https://cache.nixos.org'...
copying path '/nix/store/k23bxbf20iaa019pnpvyn32dribq0mmh-brotli-1.0.9-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/nds85bn3hvrm6kspw8i6vazydzy1ylbn-db-4.8.30' from 'https://cache.nixos.org'...
copying path '/nix/store/shv8hvhagfzpw7sm9a0qaxxgdvvngnzp-gettext-0.21' from 'https://cache.nixos.org'...
copying path '/nix/store/azf6r83nbmj23r23sgkyvw5z9a6asyzg-kexec-tools-2.0.23' from 'https://cache.nixos.org'...
copying path '/nix/store/jnn8cs1l205xqq33xpzpraiwin1szqha-keyutils-1.6.3-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/xd1vyg48narask35vcigflihgd259bdb-libcap-2.49-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/xhpxz5vng6x4fp56lfdm2sx2rkxi6sl8-libcbor-0.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4nk1xb2mbjlkgn2z7jzbsn1wjk1jraxd-libcap-ng-0.8.2' from 'https://cache.nixos.org'...
copying path '/nix/store/mwlifc1nqw4aj3jxh3j9vg0wx8gxb9fl-libedit-20210714-3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/m282q0dpc5pg4hc6ian7xynn8y22bng9-libkrb5-1.18' from 'https://cache.nixos.org'...
copying path '/nix/store/xsmcwlp1vgkbp8m9mbcyfsklb58xs6ak-libseccomp-2.5.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/9vy9s4kx641g10s9340dsn5f0dffdwyh-libxml2-2.9.12' from 'https://cache.nixos.org'...
copying path '/nix/store/8fa60wf5y9z5vp0qwgayz5zyvkphz009-nghttp2-1.43.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/ggqkxkqjn8hf7h1kgv5qz8lwas9i5z6k-nss-cacert-3.71' from 'https://cache.nixos.org'...
copying path '/nix/store/y8q2rw1icw6pmbz2xx5pgrapk9m4xga0-ncurses-6.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hsiixp3jk1c276xvqi6xpcri9b86k4qm-openssl-1.1.1l' from 'https://cache.nixos.org'...
copying path '/nix/store/r417374f3l2l93chq3jijrisf2hnq6kg-perl-5.34.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1sq250plvj582iicyc410iwrwgry1wha-perl5.34.0-Encode-Locale-1.05' from 'https://cache.nixos.org'...
copying path '/nix/store/y6zs6pd2gala463bm0sspxig27m70yh0-perl5.34.0-FCGI-0.79' from 'https://cache.nixos.org'...
copying path '/nix/store/7y2frdc7sfn9k6cixs5fjfrvd7jpgsn3-perl5.34.0-FCGI-ProcManager-0.28' from 'https://cache.nixos.org'...
copying path '/nix/store/l22kn6ljd9hnq7y8vk333n963mg5fy6b-linux-pam-1.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/59vvfrgdz7qr28zhlxsymkgdk3k4dins-perl5.34.0-HTML-TagCloud-0.38' from 'https://cache.nixos.org'...
copying path '/nix/store/kplfb61hq67x928gmib59drfqps7lz79-perl5.34.0-HTML-Tagset-3.20' from 'https://cache.nixos.org'...
copying path '/nix/store/lirvmv5wqv6hk27a0vlk460684ixkxmw-perl5.34.0-IO-HTML-1.004' from 'https://cache.nixos.org'...
copying path '/nix/store/hi71gw6srrkx9mdljmk5bb8sg2m9crrc-perl5.34.0-LWP-MediaTypes-6.04' from 'https://cache.nixos.org'...
copying path '/nix/store/yv04xcf6ql069d9m6xy1wxl2kj3hkrw7-perl5.34.0-TermReadKey-2.38' from 'https://cache.nixos.org'...
copying path '/nix/store/c3vykan6w63zx3dr1pbjv8fyaidqmrqg-perl5.34.0-Test-Needs-0.002006' from 'https://cache.nixos.org'...
copying path '/nix/store/8058l1pxir5vx4ww82m1l5190vf4vj1l-perl5.34.0-Test-RequiresInternet-0.05' from 'https://cache.nixos.org'...
copying path '/nix/store/w3mclqjn3nrjcwvblsz5388d3iikvm39-perl5.34.0-TimeDate-2.33' from 'https://cache.nixos.org'...
copying path '/nix/store/cjzxv962yy7pszwk2h433zydah68yn4d-perl5.34.0-Try-Tiny-0.30' from 'https://cache.nixos.org'...
copying path '/nix/store/8d7740ms8mi9fhkfhbjliyzzzvlr1qq9-perl5.34.0-URI-5.05' from 'https://cache.nixos.org'...
copying path '/nix/store/syy1gcwq29nzh4x9rmvcf1fd3y955fib-readline-8.1p0' from 'https://cache.nixos.org'...
copying path '/nix/store/024i1sj14fvrwc0clc3c2pygqbi1csad-rhash-1.4.2' from 'https://cache.nixos.org'...
copying path '/nix/store/sdsx061j6bbsh1yrv7a29kg7s5dmqgar-perl5.34.0-HTTP-Date-6.05' from 'https://cache.nixos.org'...
copying path '/nix/store/qlc946cgm2imhncqa9d4h926nkcp5xws-perl5.34.0-Test-Fatal-0.016' from 'https://cache.nixos.org'...
copying path '/nix/store/y2frhh7g0wc3pz391izqpz3aan6472xb-shadow-4.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/j663m9rdlnmfc3gdjzvayxslqaa74sjj-perl5.34.0-Net-HTTP-6.19' from 'https://cache.nixos.org'...
copying path '/nix/store/0cywfss0l0711v3pxvfsagba554r6gay-bash-interactive-5.1-p12' from 'https://cache.nixos.org'...
copying path '/nix/store/bar71a8vy9cr9ydyq71y7dvzfpqxglxc-perl5.34.0-File-Listing-6.14' from 'https://cache.nixos.org'...
copying path '/nix/store/xmcmv37fs5xjfd2cspnycldch2sb1nzm-perl5.34.0-HTTP-Message-6.26' from 'https://cache.nixos.org'...
copying path '/nix/store/d05978bddilwywyjx3xhrzjiam5v0v0p-perl5.34.0-WWW-RobotRules-6.02' from 'https://cache.nixos.org'...
copying path '/nix/store/hyly4hjfxpj40anz5yyjqmkzi4bz20nj-libssh2-1.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ssb4zi8k9p8x0pdk115c0sqvfwlrqlqz-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/rbrmcjppqwa6r818l6111403a2p4hs3b-util-linux-2.37.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/cw4pcva6yanikjchnjrsqgaaj8dkw20r-zstd-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5gqkfhr9whfw7y34zlx5ym2cw7lpgmzd-perl5.34.0-HTML-Parser-3.75' from 'https://cache.nixos.org'...
copying path '/nix/store/sbj5q601janhvsc4x76n6nyq85xrmpx3-perl5.34.0-HTTP-Cookies-6.09' from 'https://cache.nixos.org'...
copying path '/nix/store/mhqi0nl41y3mrvzvqajn4n3xcb1pyzch-perl5.34.0-HTTP-Daemon-6.01' from 'https://cache.nixos.org'...
copying path '/nix/store/dnvx4sa11z2d13jrl7sggc0iq1inhax4-curl-7.80.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qyxdmik46470hzn5b4cs36hm2xfnnl4x-curl-7.80.0' from 'https://cache.nixos.org'...
copying path '/nix/store/h2y7lx264xcwbnzhmpsgbfpxcrm846ss-perl5.34.0-CGI-4.51' from 'https://cache.nixos.org'...
copying path '/nix/store/gs7jc3gii4yshkp5af8b1bgmzcjm323l-perl5.34.0-HTTP-Negotiate-6.01' from 'https://cache.nixos.org'...
copying path '/nix/store/4my5m9zl0pk13d0ibphflq3mj3g0ya2i-util-linux-2.37.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/fh0jqg9p3c0ad9iiz41a6dxf46273372-kmod-29' from 'https://cache.nixos.org'...
copying path '/nix/store/xs0n04x1aqdzp112g3j4aziwam0rndrl-libarchive-3.5.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/7k0jknqjnihhg0lrxzys15ymxn06ilyp-zstd-1.5.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/650j8qkm37kw5yj6p5vm6zha9x7w8vmi-perl5.34.0-CGI-Fast-2.15' from 'https://cache.nixos.org'...
copying path '/nix/store/a70bf0dfbklpg3py8hq174szxdf55vid-kbd-2.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/pp60a4yd9bq1r09ijhnxyina31xwzmik-cmake-3.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/wabm2q2ygkrws3fzi32b1dm9f3a5bd5y-systemd-minimal-249.5' from 'https://cache.nixos.org'...
copying path '/nix/store/bvi8x1dyr5176yiz7qzfm1xv69azhfx6-libfido2-1.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/c1skrr1naciakl9diqqz1am7v7q71q8a-openssh-8.8p1' from 'https://cache.nixos.org'...
copying path '/nix/store/khilbv2w0ixj55clcpsjzpaq0l1bhh2j-autoconf-2.71' from 'https://cache.nixos.org'...
copying path '/nix/store/ji2ffvh650p2pabqj3y0crl29iv1jpix-perl5.34.0-libwww-perl-6.49' from 'https://cache.nixos.org'...
copying path '/nix/store/7b83ibcsxmnp56xs8cvv08f1ywpn53rw-go-1.16.12' from 'https://cache.nixos.org'...
copying path '/nix/store/8gdz1yz9ng3gbs6ddpz8mgkn9rq1wd9f-git-2.34.1' from 'https://cache.nixos.org'...
building '/nix/store/ga5687srqs64ibvwsxmzifxrdrxx1iwz-source.drv'...
exporting https://github.com/cockroachdb/cockroach.git (rev v21.2.4) into /nix/store/rr350ldvxy9h0k823k0vg6xskz2bx3jl-source
Initialized empty Git repository in /nix/store/rr350ldvxy9h0k823k0vg6xskz2bx3jl-source/.git/
remote: Enumerating objects: 11779, done.
remote: Counting objects: 100% (11779/11779), done.
remote: Compressing objects: 100% (10031/10031), done.
remote: Total 11779 (delta 2438), reused 4623 (delta 1206), pack-reused 0
Receiving objects: 100% (11779/11779), 67.71 MiB | 14.64 MiB/s, done.
Resolving deltas: 100% (2438/2438), done.
From https://github.com/cockroachdb/cockroach
 * tag               v21.2.4    -> FETCH_HEAD
Switched to a new branch 'fetchgit'
Submodule 'c-deps/geos' (https://github.com/cockroachdb/geos.git) registered for path 'c-deps/geos'
Submodule 'c-deps/jemalloc' (https://github.com/cockroachdb/jemalloc.git) registered for path 'c-deps/jemalloc'
Submodule 'c-deps/krb5' (https://github.com/cockroachdb/krb5.git) registered for path 'c-deps/krb5'
Submodule 'c-deps/libedit' (https://github.com/cockroachdb/libedit.git) registered for path 'c-deps/libedit'
Submodule 'c-deps/proj' (https://github.com/cockroachdb/PROJ.git) registered for path 'c-deps/proj'
Submodule 'pkg/ui/yarn-vendor' (https://github.com/cockroachdb/yarn-vendored.git) registered for path 'pkg/ui/yarn-vendor'
Submodule 'vendor' (https://github.com/cockroachdb/vendored) registered for path 'vendor'
Initialized empty Git repository in /nix/store/rr350ldvxy9h0k823k0vg6xskz2bx3jl-source/c-deps/geos/.git/
remote: Enumerating objects: 1429, done.
remote: Counting objects: 100% (1429/1429), done.
remote: Compressing objects: 100% (1376/1376), done.
remote: Total 1429 (delta 242), reused 274 (delta 37), pack-reused 0
Receiving objects: 100% (1429/1429), 2.49 MiB | 10.39 MiB/s, done.
Resolving deltas: 100% (242/242), done.
From https://github.com/cockroachdb/geos
 * branch            read_m     -> FETCH_HEAD
 * [new branch]      read_m     -> origin/read_m
Switched to a new branch 'fetchgit'
Initialized empty Git repository in /nix/store/rr350ldvxy9h0k823k0vg6xskz2bx3jl-source/c-deps/jemalloc/.git/
remote: Enumerating objects: 251, done.
remote: Counting objects: 100% (251/251), done.
remote: Compressing objects: 100% (224/224), done.
remote: Total 251 (delta 30), reused 94 (delta 18), pack-reused 0
Receiving objects: 100% (251/251), 482.40 KiB | 4.27 MiB/s, done.
Resolving deltas: 100% (30/30), done.
From https://github.com/cockroachdb/jemalloc
 * branch            crl-release-4.5.0 -> FETCH_HEAD
 * [new branch]      crl-release-4.5.0 -> origin/crl-release-4.5.0
Switched to a new branch 'fetchgit'
Initialized empty Git repository in /nix/store/rr350ldvxy9h0k823k0vg6xskz2bx3jl-source/c-deps/krb5/.git/
remote: Enumerating objects: 2839, done.
remote: Counting objects: 100% (2839/2839), done.
remote: Compressing objects: 100% (2665/2665), done.
remote: Total 2839 (delta 542), reused 846 (delta 118), pack-reused 0
Receiving objects: 100% (2839/2839), 5.99 MiB | 11.80 MiB/s, done.
Resolving deltas: 100% (542/542), done.
From https://github.com/cockroachdb/krb5
 * branch            text_fix   -> FETCH_HEAD
 * [new branch]      text_fix   -> origin/text_fix
Switched to a new branch 'fetchgit'
Initialized empty Git repository in /nix/store/rr350ldvxy9h0k823k0vg6xskz2bx3jl-source/c-deps/libedit/.git/
remote: Enumerating objects: 99, done.
remote: Counting objects: 100% (99/99), done.
remote: Compressing objects: 100% (84/84), done.
remote: Total 99 (delta 16), reused 75 (delta 12), pack-reused 0
Unpacking objects: 100% (99/99), 434.30 KiB | 2.93 MiB/s, done.
From https://github.com/cockroachdb/libedit
 * branch            crl-release-20190324-3.1 -> FETCH_HEAD
 * [new branch]      crl-release-20190324-3.1 -> origin/crl-release-20190324-3.1
Switched to a new branch 'fetchgit'
Initialized empty Git repository in /nix/store/rr350ldvxy9h0k823k0vg6xskz2bx3jl-source/c-deps/proj/.git/
remote: Enumerating objects: 411, done.
remote: Counting objects: 100% (411/411), done.
remote: Compressing objects: 100% (398/398), done.
remote: Total 411 (delta 51), reused 141 (delta 7), pack-reused 0
Receiving objects: 100% (411/411), 16.11 MiB | 25.22 MiB/s, done.
Resolving deltas: 100% (51/51), done.
From https://github.com/cockroachdb/PROJ
 * branch            493_crdb   -> FETCH_HEAD
 * [new branch]      493_crdb   -> origin/493_crdb
Switched to a new branch 'fetchgit'
Initialized empty Git repository in /nix/store/rr350ldvxy9h0k823k0vg6xskz2bx3jl-source/pkg/ui/yarn-vendor/.git/
remote: Enumerating objects: 4989, done.
remote: Counting objects: 100% (4989/4989), done.
remote: Compressing objects: 100% (4988/4988), done.
remote: Total 4989 (delta 1), reused 4988 (delta 1), pack-reused 0
Receiving objects: 100% (4989/4989), 334.57 MiB | 22.17 MiB/s, done.
Resolving deltas: 100% (1/1), done.
From https://github.com/cockroachdb/yarn-vendored
 * branch            add-react-testing-library -> FETCH_HEAD
 * [new branch]      add-react-testing-library -> origin/add-react-testing-library
Switched to a new branch 'fetchgit'
Initialized empty Git repository in /nix/store/rr350ldvxy9h0k823k0vg6xskz2bx3jl-source/vendor/.git/
remote: Enumerating objects: 10918, done.
remote: Counting objects: 100% (10918/10918), done.
remote: Compressing objects: 100% (8134/8134), done.
remote: Total 10918 (delta 2233), reused 7899 (delta 1728), pack-reused 0
Receiving objects: 100% (10918/10918), 17.51 MiB | 13.01 MiB/s, done.
Resolving deltas: 100% (2233/2233), done.
From https://github.com/cockroachdb/vendored
 * branch            release-21.2 -> FETCH_HEAD
 * [new branch]      release-21.2 -> origin/release-21.2
Switched to a new branch 'fetchgit'
removing `.git'...
building '/nix/store/ccb1hbbx5cfc2q08kk1dhvcq93i5qwn0-cockroach-21.2.4.drv'...
unpacking sources
unpacking source archive /nix/store/rr350ldvxy9h0k823k0vg6xskz2bx3jl-source
source root is source
patching sources
patching script interpreter paths in .
./scripts/azworker.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/bench: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/diff-example.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/purge-terraform.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/verify-release-binaries.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/plandiff: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/log2html.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/roachtest-gobench.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/pprof: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/torch: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/ls-files.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/localmetrics/import-csv.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./scripts/goescape: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/tag-custom-build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/git-blame-stats.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./scripts/winworker.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/deplicense.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/gceworker.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/authors.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./tools/bazel: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/acceptance/testdata/psql/test-psql.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/acceptance/testdata/psql/test-psql-unix.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/acceptance/testdata/psql/test-psql-notls.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/acceptance/prepare.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/acceptance/compose/gss/kdc/start.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./pkg/acceptance/compose/gss/psql/start.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./pkg/acceptance/compose/gss/python/start.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/acceptance/run.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/cmd/roachtest/roachstress.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/cmd/roachprod/docker/entrypoint.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/cmd/roachprod/docker/build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/cmd/roachprod/docker/push.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/cmd/bazci/testdata/bazel-bin/pkg/cmd/fake_bin/fake_bin_/fake_bin: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/geo/wkt/generate.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./pkg/geo/geomfn/bench.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./pkg/compose/prepare.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/compose/run.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/util/leaktest/add-leaktest.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./pkg/util/leaktest/check-leaktest.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./pkg/util/fsm/gen/reports.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/util/interval/generic/gen.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/ui/workspaces/db-console/scripts/font-gen: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./pkg/security/securitytest/test_certs/regenerate.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./pkg/roachprod/install/scripts/start_test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/sql/pgwire/pgcode/generate.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./pkg/sql/parser/help_gen_test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/sql/parser/sql-gen.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/sql/catalog/catalogkv/testdata/unwrap_validation/fkupgrade/generate.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/sql/opt/testutils/opttester/testfixtures/rewrite_stats.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/ccl/sqlproxyccl/run_proxy.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-random-syntax.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-nightly-pebble-metamorphic.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-assert-clean.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-testrace.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/bootstrap/bootstrap-ssd.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/bootstrap/install-azure-cli.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/bootstrap/bootstrap-debian.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/bootstrap/autoshutdown.cron.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/bootstrap/bootstrap-unison.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/tests/testrace.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/tests/maybe_stressrace.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/tests/lint_impl.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/tests/maybe_stress.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/tests/unit_tests_impl.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/tests/unit_tests.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/tests/lint.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/tests/bench_impl.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/tests/testrace_impl.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/tests/bench.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/tests/maybe_stress_impl.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/builds/build_impl.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/builds/build_linux_x86_64.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/builds/build_windows_x86_64.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/builds/build_linux_arm64.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/builds/build_macos_x86_64.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-testlogic-verbose.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/go-version-check.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-publish-s3-binaries.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/verify-archive.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-verify-archive.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-weekly-roachtest.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/bazelutil/bazel-generate.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/bazelutil/check.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/bazelutil/generate_redact_safe.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/bazelutil/stamp.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/deploy/cockroach.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./build/release/teamcity-mark-build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/release/teamcity-mark-build-internal-rc.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/release/teamcity-publish-release.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/release/teamcity-make-and-publish-build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/release/teamcity-mark-build-qualified.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/release/teamcity-update-latest-build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/release/teamcity-roachtest-qualification.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/release/teamcity-publish-redhat-release.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/release/teamcity-mark-build-internal-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/release/teamcity-mark-as-tested.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-publish-artifacts.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/toolchains/toolchainbuild/buildtoolchains.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/toolchains/toolchainbuild/perform-build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-rebuild-agent.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/builder/mkrelease.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/builder/entrypoint.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-urlcheck.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/disable-hyperv-timesync.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-roachtest-invoke.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-compile-build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-docs-issue-generation.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-build-test-binary.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-build-toolchains.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-nightly-roachtest.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-compile-builds.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-testlogicrace.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-trigger.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-reset-nightlies.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-compose.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-maybe-stressrace.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-bless-provisional-binaries.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-check.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-check-genfiles.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/werror.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/bazelbuilder/autom4te: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-maybe-stress.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-nightly-pebble.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-local-roachtest.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-roachtest-stress.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/node-run.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-sqllogictest.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-stress.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-go-test-precompiled.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-acceptance.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-test-deadlock.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/vendor_rebuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-bench.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/builder.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./githooks/post-checkout: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./githooks/prepare-commit-msg: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./githooks/post-rewrite: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./githooks/post-merge: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./githooks/commit-msg: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./cloud/kubernetes/demo.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./c-deps/geos/tools/findclassfiles: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/geos/tools/ci/script_autotools.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash -e"
./c-deps/geos/tools/ci/script_cmake.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash -e"
./c-deps/geos/tools/ci/script.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash -e"
./c-deps/geos/tools/astyle.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/geos/debian/rules: interpreter directive changed from "#!/usr/bin/make -f" to "/nix/store/ba439awj33pw4l4bj95k4dy58nx69b8v-gnumake-4.3/bin/make -f"
./c-deps/geos/debian/makedoc: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/geos/tests/xmltester/safe_to_xml.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/geos/tests/xmltester/JTSXMLTester.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/geos/autogen.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/geos/doc/example.tosql: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/lib/krb5/krb/transit-tests: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/lib/rpc/unit-test/rpc_test_setup.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/kdc/rtscript: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/kadmin/scripts/inst-hdrs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/kadmin/cli/k5srvutil.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/kadmin/testing/scripts/find-make.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/kadmin/testing/scripts/init_db: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/kadmin/testing/scripts/start_servers: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/kadmin/testing/scripts/env-setup.shin: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/kadmin/testing/scripts/stop_servers: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/kadmin/testing/scripts/stop_servers_local: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/kadmin/testing/scripts/start_servers_local: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/config/ren2long: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/config/mkinstalldirs: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/config/install-sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/config/config.sub: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/config/move-if-changed: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/config/config.guess: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/util/check-ac-syms: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/util/getsyms: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/util/krb5-send-pr.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/util/lndir: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/util/trim-valgrind-logs: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/util/mkrel: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/util/ss/config_script: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/util/ss/mk_cmds.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/util/et/compile_et.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/util/et/config_script: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/tests/dejagnu/pkinit-certs/make-certs.sh: interpreter directive changed from "#!/bin/sh -e" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh -e"
./c-deps/krb5/src/tests/dejagnu/proxy-certs/make-certs.sh: interpreter directive changed from "#!/bin/sh -e" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh -e"
./c-deps/krb5/src/build-tools/krb5-config.in: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/proj/src/runmultistresstest.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/proj/travis/add_deploy_key.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./c-deps/proj/travis/before_install.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./c-deps/proj/travis/docker.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./c-deps/proj/travis/build_docs.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./c-deps/proj/travis/deploy_website.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./c-deps/proj/autogen.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/build-aux/install-sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/build-aux/config.sub: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/build-aux/config.guess: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/coverage.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/autogen.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/include/jemalloc/jemalloc_mangle.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/include/jemalloc/jemalloc.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/include/jemalloc/internal/private_namespace.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/include/jemalloc/internal/smoothstep.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/include/jemalloc/internal/size_classes.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/include/jemalloc/internal/public_unnamespace.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/include/jemalloc/internal/private_unnamespace.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/include/jemalloc/internal/public_namespace.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/include/jemalloc/jemalloc_rename.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/libedit/missing: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/libedit/install-sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/libedit/compile: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/libedit/config.sub: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/libedit/config.guess: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/libedit/depcomp: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./monitoring/demo/config/roach-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./dev: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
configuring
building
sh: line 1: ps: command not found
Makefile:248: *** GOPATH is not set and could not be automatically determined.  Stop.
builder for '/nix/store/ccb1hbbx5cfc2q08kk1dhvcq93i5qwn0-cockroach-21.2.4.drv' failed with exit code 2
error: build of '/nix/store/ccb1hbbx5cfc2q08kk1dhvcq93i5qwn0-cockroach-21.2.4.drv' failed
