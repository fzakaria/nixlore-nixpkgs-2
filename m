From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc942: make it work
Date: Wed, 21 Sep 2022 22:53:45 +0000
Message-ID: <191618.c1254314758@nixpkgs.nixlore.dev>
In-Reply-To: <191618@nixpkgs.nixlore.dev>
References: <191618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191618#issuecomment-1254314758
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note to self for later:
```
error: build of '/nix/store/0b6znjv12cl3kipiwq7b4s7xybwghffc-ghc-source-gen-0.4.3.0.drv', '/nix/store/0hd4mzb9hr4baihj5f5d3x2577rkvy9r-regex-rure-0.1.2.0.drv', '/nix/store/0yddwkana0pv7av04bb2paim2shf5d6d-hlint-3.4.1.drv', '/nix/store/48glx2agpmdwca45c6r5b4yk1y7ppafg-servant-docs-0.12.drv', '/nix/store/4qkhwazmgqskvksjvrcyidswrhsfhf7p-servant-auth-server-0.4.7.0.drv', '/nix/store/4xdlj3cv91x6b3fbs7x5z51bxdq4bmx0-ghc-lib-parser-ex-9.2.1.1.drv', '/nix/store/6q10wnxz5hbq9yh5pk1pz8gpvc1p1cy8-servant-auth-swagger-0.2.10.1.drv', '/nix/store/awshsdbxhghwrd50rq759hvrh4az60ns-retrie-1.2.0.1.drv', '/nix/store/d8xcydixmv2x5m3g8gvynjzz1gyjcyc5-cabal-install-3.8.1.0.drv', '/nix/store/f5a7wg75f4sj0xgvza43ys2vd1hl54c9-servant-auth-docs-0.2.10.0.drv', '/nix/store/f984zfznhqlccy4cpm9f9ngh0v6my07c-tomland-1.3.3.1.drv', '/nix/store/fc8yypsh1xq3npv1hk4jhk0qgdyl32a5-tasty-hedgehog-1.1.0.0.drv', '/nix/store/fkq40aylz9jy6z2ma4nf3i8al59sw1w0-servant-auth-0.4.1.0.drv', '/nix/store/hls03ka4lm2lnxjz7a66964l9dcqf7lf-jacinda-1.1.0.0.drv', '/nix/store/m1m1vimd67s4xim2qpsymg5g30vx2iq9-ormolu-0.5.0.1.drv', '/nix/store/m7ly3c0j05ji6v9l1qf3yki4nwvs78rf-double-conversion-2.0.4.1.drv', '/nix/store/md1lfhll1gbc6xbhvc03xc6w2d3xhpn3-ghc-lib-9.2.4.20220729.drv', '/nix/store/mgp1iz5lcrfy52wqaf90qkd5j4lpbgf5-servant-swagger-1.1.11.drv', '/nix/store/nrlzk5cxfkh1i91k58i0xwsydjjdhv51-hiedb-0.4.1.0.drv', '/nix/store/nx7pacybizx0xvas9bs2ww2j8b9r5mfk-servant-multipart-0.12.1.drv', '/nix/store/pjvhx5d80pzs7qwknbsqsf5mifp13xfn-hls-fourmolu-plugin-1.0.3.0.drv', '/nix/store/pk8yi0rp8yv635cdvwkr25vv7wpf4qzs-servant-foreign-0.15.4.drv', '/nix/store/qdn7x08bgcksyg87pih1c513mkrk45mx-implicit-hie-cradle-0.5.0.0.drv', '/nix/store/sai0kx6issymhsza5kywsbfjaii7jnca-shelly-1.10.0.drv', '/nix/store/sfhqp52p1gjy218ywwhi57spwb2jbshg-hls-ormolu-plugin-1.0.2.1.drv', '/nix/store/vmlj0lh36297170nfvv2n3i7988vkli7-servant-0.19.drv', '/nix/store/w595libzbvkxjaqfr22abm6j7ka3l4pc-ghc-exactprint-1.5.0.drv', '/nix/store/wclj4pi9j8dhs47pzmx25v5kwk3idsxb-dbus-1.2.26.drv', '/nix/store/wfnzx2dg7g5r1n7d31gqllxk2hrajbl8-fourmolu-0.6.0.0.drv', '/nix/store/wr6ssw2alp3vh8kzsxjjgdn893ymd5xv-ghc-lib-parser-9.2.4.20220729.drv', '/nix/store/xb2sgw3jkh13939xa3kqm31x0nrrxdsv-doctest-0.20.0.drv', '/nix/store/zrhnrf6p320nw1dyzw1bx6y1qx1qd49z-aeson-diff-1.1.0.13.drv' failed
```
