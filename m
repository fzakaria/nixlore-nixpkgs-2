From: "nigelgbanks" <nigelgbanks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.vadimcn.vscode-lldb fails to build
Date: Thu, 09 Jun 2022 21:23:02 +0000
Message-ID: <176697.c1151639708@nixpkgs.nixlore.dev>
In-Reply-To: <176697@nixpkgs.nixlore.dev>
References: <176697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176697#issuecomment-1151639708
X-GitHub-Login: nigelgbanks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a side note I tried updating to the latest release of `vscode-extensions.vadimcn.vscode-lldb` `1.7.0` but I can't sort out why the `npm` dependencies fail to install.

Build Log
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
unpacking source archive /nix/store/s2cp0pdjsx4and4hrpz2hsj9igm7dwk1-build-deps
unpacking source archive /nix/store/srz1a3127falw2bl3rhqg44wgj6gjv4r-json-ext-0.5.7.tgz
unpacking source archive /nix/store/frm0bki976j92y3jn8b229jwsmc6i24a-gen-mapping-0.3.1.tgz
unpacking source archive /nix/store/akbv9dgfanjzp0hlcw6gb4scpbsixlxc-resolve-uri-3.0.7.tgz
unpacking source archive /nix/store/j39y0h2k0ln1mh863fa14v4g1vka6lhs-set-array-1.1.1.tgz
unpacking source archive /nix/store/ypv9br9mr9xhj5qr6s9cni5q892dh068-source-map-0.3.2.tgz
unpacking source archive /nix/store/9r5sswzgkd593wjala5x2m4cb0iaah1h-sourcemap-codec-1.4.13.tgz
unpacking source archive /nix/store/iys3zswq4dp9izhlyfhcf7idfgxggwgf-trace-mapping-0.3.13.tgz
unpacking source archive /nix/store/x9bn38s8p8jq7qhwsn3bhpdn5c4bd84k-eslint-8.4.2.tgz
unpacking source archive /nix/store/jhn6qflmgrg7lz50iy2dvplb9lkr96fa-eslint-scope-3.7.3.tgz
unpacking source archive /nix/store/56ba2m3plal8p2278rqcsr6h9bqgl8kv-estree-0.0.51.tgz
unpacking source archive /nix/store/fspsrmzj3xh60l2yqb3bjn15rxyfwhvc-json-schema-7.0.11.tgz
unpacking source archive /nix/store/b2xrg8vk3b0sygqb8j2w3ymf5ppm3fw8-mocha-7.0.2.tgz
unpacking source archive /nix/store/7732p2papnii8mkl128097iidy12x281-node-8.10.66.tgz
unpacking source archive /nix/store/fwzwyb0pszpl084bylw99g23fxn3b7p0-vscode-1.67.0.tgz
unpacking source archive /nix/store/p3q0axlr3h9qr5h232krd8bia6sw9gvv-yauzl-2.10.0.tgz
unpacking source archive /nix/store/ddh9w8gwih4i4k2ppn7y26w7rbfmwddx-promise-all-settled-1.1.2.tgz
unpacking source archive /nix/store/m11vbfnvllq1injsp5imghfkki0wcvkl-ast-1.11.1.tgz
unpacking source archive /nix/store/nmpw2wh7cbbzl86x6i3bs411rcfpyxj2-floating-point-hex-parser-1.11.1.tgz
unpacking source archive /nix/store/7634d27di4ggc369lh29kcgxwxj7x5ri-helper-api-error-1.11.1.tgz
unpacking source archive /nix/store/np0s3mvvrxawics9vsqrhv2h9f8bm9z5-helper-buffer-1.11.1.tgz
unpacking source archive /nix/store/rr5mz9vafjd0r8k2bj5lq4wwpjdlidyf-helper-numbers-1.11.1.tgz
unpacking source archive /nix/store/1phif3prwp6b73k0bhp7vl733j9ff4va-helper-wasm-bytecode-1.11.1.tgz
unpacking source archive /nix/store/qc8bcllgdk77bxbgdhm6gfq79326asam-helper-wasm-section-1.11.1.tgz
unpacking source archive /nix/store/am0ix691bbnlw7jjk12r0db4q3akmcba-ieee754-1.11.1.tgz
unpacking source archive /nix/store/6lnnl7wmg0ff50ykm6wgkxzdc79ay12h-leb128-1.11.1.tgz
unpacking source archive /nix/store/rramq1ckd5imw2a101bbf7v3f8y50wbd-utf8-1.11.1.tgz
unpacking source archive /nix/store/ay5vx7rjjjwzpwha8mm5jjcbw40n33ih-wasm-edit-1.11.1.tgz
unpacking source archive /nix/store/if4r2882dyg1g9b5cj89kqp9lbwgrhn1-wasm-gen-1.11.1.tgz
unpacking source archive /nix/store/b5s15j53z7cx9yp93qmq6v6rxl38qn1g-wasm-opt-1.11.1.tgz
unpacking source archive /nix/store/mj76hblwh5wf8blfp8xf5gzamiah2ya2-wasm-parser-1.11.1.tgz
unpacking source archive /nix/store/zdg9ixkkidfib8rv374rpcj80hckv0hh-wast-printer-1.11.1.tgz
unpacking source archive /nix/store/pahwa6i3kjmgra9qa2c1sg292c6gb5cr-configtest-1.1.1.tgz
unpacking source archive /nix/store/9wsazrz4gma6c570vr6jcsaqn92i921w-info-1.4.1.tgz
unpacking source archive /nix/store/n5iclsjxz6z49nkksin6yv6f3lm3naar-serve-1.6.1.tgz
unpacking source archive /nix/store/d37wqg00zjh7c797dyg2isw62bk59zck-ieee754-1.2.0.tgz
unpacking source archive /nix/store/j8h763zjmlz0kps0s9mg3mc1zr7pfq44-long-4.2.2.tgz
unpacking source archive /nix/store/84d4pl0hij79la6ap9ic0zzrc4f9pqvq-acorn-8.7.1.tgz
unpacking source archive /nix/store/810bqyfy84622zdkz3bcs9iny6r60d00-acorn-import-assertions-1.8.0.tgz
unpacking source archive /nix/store/rv5d9i32rdnhd5a2idfmsjb66qg0a2k5-ajv-6.12.6.tgz
unpacking source archive /nix/store/r60si7sfbvgx4bi5m73795pz5lgh42pi-ajv-keywords-3.5.2.tgz
unpacking source archive /nix/store/ndb05g462897kd4g7f3s2x6k62flpx0k-ansi-colors-4.1.1.tgz
unpacking source archive /nix/store/65lxl9nrpk1dm5s9nri5cjzcr41yv5hw-ansi-regex-3.0.1.tgz
unpacking source archive /nix/store/75fzpbkc8vr0k07vm1s2w7jbdkzhbg15-ansi-styles-4.3.0.tgz
unpacking source archive /nix/store/kwgx5nh4vim20snz1nhj6axqc5p11azg-anymatch-3.1.2.tgz
unpacking source archive /nix/store/xr27a4y20n0q67vb7rhzz0qy1z7bqbj4-argparse-2.0.1.tgz
unpacking source archive /nix/store/ndbz8484c1kx2wpla6i23izyi5a61a5q-azure-devops-node-api-10.2.2.tgz
unpacking source archive /nix/store/mwgc2dnzgxn3k69qabji5yd8vjhigzz6-balanced-match-1.0.2.tgz
unpacking source archive /nix/store/qr7hxqv8xgda3ah3247zsysicb75gvfq-big.js-5.2.2.tgz
unpacking source archive /nix/store/5wy58af6hihshxkw5lj25yh494fmvc67-binary-extensions-2.2.0.tgz
unpacking source archive /nix/store/ykmnh8kpr4ca92hk9zvfaflqwzfrlxd6-boolbase-1.0.0.tgz
unpacking source archive /nix/store/x5jga3jrdl6cprja3w53cd3jrss6w28w-brace-expansion-1.1.11.tgz
unpacking source archive /nix/store/f04719ka7z460g3g4jlkj9qkcrdspadv-braces-3.0.2.tgz
unpacking source archive /nix/store/ifzkx9r72bchwqp21fxk8a4cya7ka7g0-browser-stdout-1.3.1.tgz
unpacking source archive /nix/store/4vr2y38rvxss1j4845v144wb8frsbf6w-browserslist-4.20.4.tgz
unpacking source archive /nix/store/2b7m61rr5031figh9cgr2gx775pxzjpk-buffer-crc32-0.2.13.tgz
unpacking source archive /nix/store/0rkyy82q1xafhiai3frdxn08wj3j1n3w-buffer-from-1.1.2.tgz
unpacking source archive /nix/store/cq659nc5ci8b2izcdiam8i5096rr34cx-call-bind-1.0.2.tgz
unpacking source archive /nix/store/n4nyw20x9hfrdcx5d0l135qlzpl49ias-camelcase-6.3.0.tgz
unpacking source archive /nix/store/1q3vqyy45v60a5gn8f9ydi3aafb0nmzb-caniuse-lite-1.0.30001349.tgz
unpacking source archive /nix/store/d23kj8clmzy76jsy5vrhs81gc4pnalas-chalk-4.1.2.tgz
unpacking source archive /nix/store/qcc93wmykn6q890myaxfjahb8qr516k4-supports-color-7.2.0.tgz
unpacking source archive /nix/store/a4m3yl3js3jimhh79f088vg7nnd8v8wb-cheerio-1.0.0-rc.11.tgz
unpacking source archive /nix/store/98485365r8hmcqmgia95fxmxardi2p3a-cheerio-select-2.1.0.tgz
unpacking source archive /nix/store/znfq22x7wzfpq4r1nbzm6mmr614d07l4-chokidar-3.5.1.tgz
unpacking source archive /nix/store/adycpl55q1j8j1k970cwsx0fir31fipc-chrome-trace-event-1.0.3.tgz
unpacking source archive /nix/store/823wfhs6xg43ki6mi51hr326348llld1-cliui-7.0.4.tgz
unpacking source archive /nix/store/8nki2h7k7l072lb9qjvxp5288r9330rd-ansi-regex-5.0.1.tgz
unpacking source archive /nix/store/qljbmfymxj03klasr9wmx2n3h82amrib-is-fullwidth-code-point-3.0.0.tgz
unpacking source archive /nix/store/bvchkm8h5kvnhjg4z75f9qz4j0x9spvs-string-width-4.2.3.tgz
unpacking source archive /nix/store/bws5ahf4h8l5j70ickz47aa94ymx3n8f-strip-ansi-6.0.1.tgz
unpacking source archive /nix/store/3mb8zzqgdz5ppy9q4i2cd7bxhpx04mhs-clone-deep-4.0.1.tgz
unpacking source archive /nix/store/x60243664ibqmb5bnx5w0rsl7xbpf1rg-color-convert-2.0.1.tgz
unpacking source archive /nix/store/j61m49spvhshpil9z2qkjws4s2l4d2q3-color-name-1.1.4.tgz
unpacking source archive /nix/store/v4qvf3ch9bf3ljjsmkna2jb2jyn6q1p7-colorette-2.0.17.tgz
unpacking source archive /nix/store/vxs3ljby4k42hw0ycdr4w7l6abkcha6y-commander-6.2.1.tgz
unpacking source archive /nix/store/94ml3w00f0czcdvdizpx6cjqh1qdq5c4-concat-map-0.0.1.tgz
unpacking source archive /nix/store/470ndadv00v1zkzqfdjkc3bbzzqxin6z-core-util-is-1.0.3.tgz
unpacking source archive /nix/store/vnv7l7vrwnkmycak8iv2iqwhkchqbmbj-cross-spawn-7.0.3.tgz
unpacking source archive /nix/store/fns6vlmwmyq3bz63hpbd1s2wgdkbmxwj-css-select-5.1.0.tgz
unpacking source archive /nix/store/cdvz76cba5hgs5zlizxgmn5q6ci9jfif-css-what-6.1.0.tgz
unpacking source archive /nix/store/rz76lzwwhlqk0hrj46b4yaan99s21swf-debug-4.3.1.tgz
unpacking source archive /nix/store/lc4rclv3327mnkvm33f3zbkqqc0jl9rc-ms-2.1.2.tgz
unpacking source archive /nix/store/564zf2wn3xh0xrill6hxrghg6irlydq2-decamelize-4.0.0.tgz
unpacking source archive /nix/store/dksn49xp0kdkm0b9rah59lrvig697b5q-denodeify-1.2.1.tgz
unpacking source archive /nix/store/vk6908rb2xw3ap9pi2bbj5jddqkqlfrx-diff-5.0.0.tgz
unpacking source archive /nix/store/g5g78byy6021aw346yqp1krxjlhmvvpn-dom-serializer-2.0.0.tgz
unpacking source archive /nix/store/mh2cklgw63kmfvjmbfjkd3907k64sxm6-domelementtype-2.3.0.tgz
unpacking source archive /nix/store/61jvhapn81qkhldvcnrnd7kszhmmyz6p-domhandler-5.0.3.tgz
unpacking source archive /nix/store/bx0jsk0idcxqjkwrjmygjif94r0j7gbr-domutils-3.0.1.tgz
unpacking source archive /nix/store/kg3m2jxvb0yj88y81dn2cp9hqjzkmvaf-electron-to-chromium-1.4.147.tgz
unpacking source archive /nix/store/5k5zw6g3cpbswnydzdj5h2n07m112ija-emoji-regex-8.0.0.tgz
unpacking source archive /nix/store/dwnif7zkqg3q2lyilxj4nwnkkaxgkzqd-emojis-list-3.0.0.tgz
unpacking source archive /nix/store/hjk7jb0fw4nls0kvqs2p9q4k5a4nw3hi-enhanced-resolve-5.9.3.tgz
unpacking source archive /nix/store/9v6zfdvn3sir3zfhrac8sm91ycr4nvzq-entities-4.3.0.tgz
unpacking source archive /nix/store/l57zkgcbnpi7i7wn9v94avf43balqk7m-envinfo-7.8.1.tgz
unpacking source archive /nix/store/v73yfhnvdqiaihbj6xzvsi7rdxv71bm4-errno-0.1.8.tgz
unpacking source archive /nix/store/g3drwwybqb4p95nmsd1g1srmlqcalyp5-es-module-lexer-0.9.3.tgz
unpacking source archive /nix/store/ciiwsh2km0sfipm7rjilck2bkd64hgw8-escalade-3.1.1.tgz
unpacking source archive /nix/store/ks77hsahqjqxvp91zf25m05n0zzfgvpz-escape-string-regexp-4.0.0.tgz
unpacking source archive /nix/store/b60awdzzkk7423g7gss0475f2b4kbffa-eslint-scope-5.1.1.tgz
unpacking source archive /nix/store/0a8cfvam9sw79kbqwyaqjklna4096xc3-esrecurse-4.3.0.tgz
unpacking source archive /nix/store/7494x2r5wcvpikql6h946gwayr358k72-estraverse-5.3.0.tgz
unpacking source archive /nix/store/5afnxj2zk9bdq1v8mfw72p9pdv6l5y21-estraverse-4.3.0.tgz
unpacking source archive /nix/store/pwxfhlkmbjixi0hljxrbyf5f9k35528j-events-3.3.0.tgz
unpacking source archive /nix/store/v8r9xkp0m7f7my0pl2c3lfx8z401qkns-execa-5.1.1.tgz
unpacking source archive /nix/store/cjk54qlda58jydinf8aldn3f2a0y6bda-fast-deep-equal-3.1.3.tgz
unpacking source archive /nix/store/jgidxwahv01x3xzjgdzbv98nfmp4nj3w-fast-json-stable-stringify-2.1.0.tgz
unpacking source archive /nix/store/c59vdyl952aax9y8pqsirv2shcy3rsa5-fastest-levenshtein-1.0.12.tgz
unpacking source archive /nix/store/bbmp5k9pgzgpcqz8whk48h7jib9gxjcs-fd-slicer-1.1.0.tgz
unpacking source archive /nix/store/frg58y1m6fvdsrs7k05l754gsgw759w5-fill-range-7.0.1.tgz
unpacking source archive /nix/store/dqfjkr6iz7wv5m9qnva2mlis7xz9r80z-find-up-5.0.0.tgz
unpacking source archive /nix/store/xyskz2nnp2if248vihhpvg648nwin5wb-flat-5.0.2.tgz
unpacking source archive /nix/store/bjd54gmzlpynxwxcyzlfifis2b12h5ar-fs.realpath-1.0.0.tgz
unpacking source archive /nix/store/31n18mn0n32baxipj33bdihq85xqig75-fsevents-2.3.2.tgz
unpacking source archive /nix/store/9gxaxxjpyzsgjhqmzd2l1gilf6bya3z6-function-bind-1.1.1.tgz
unpacking source archive /nix/store/7ql2c50f0mz5vd0h8ws2lc4lxk2vyp5b-get-caller-file-2.0.5.tgz
unpacking source archive /nix/store/m8zn6chrmhhhr04358m50qggwzpmx37v-get-intrinsic-1.1.1.tgz
unpacking source archive /nix/store/v6nc4s349ya7ylphs79impbrlkznq82a-get-stream-6.0.1.tgz
unpacking source archive /nix/store/c0agaclhjn92f8ca7830qs04idk0gnym-glob-7.1.6.tgz
unpacking source archive /nix/store/kymbhm46jg3m96vd8pwjrn4icz13h7r8-glob-parent-5.1.2.tgz
unpacking source archive /nix/store/0syai1fk521a4crdl2qfyw4cpxdnk8c1-glob-to-regexp-0.4.1.tgz
unpacking source archive /nix/store/zdpwbkmnwqfdl08p3capl5qi7i661mz4-graceful-fs-4.2.10.tgz
unpacking source archive /nix/store/3dia989fa7m6xx0rxqjjcw8p3wh5knas-growl-1.10.5.tgz
unpacking source archive /nix/store/5mjkbd03nrb2qnf6jd7drhids88wl3ci-has-1.0.3.tgz
unpacking source archive /nix/store/rdryr4bffc2pn4d216mignqwrxmlz49c-has-flag-4.0.0.tgz
unpacking source archive /nix/store/faf594nphq98jd0m1nc5c60921gfpya7-has-symbols-1.0.3.tgz
unpacking source archive /nix/store/5gg9fkxscn795qhkidmayshbaqv8vc5s-he-1.2.0.tgz
unpacking source archive /nix/store/bb8ph3cz8p0jl6x2p77shwcmp021idyd-htmlparser2-8.0.1.tgz
unpacking source archive /nix/store/4amhvf3fi2sg3mmpcf3n10pikxn21xn7-human-signals-2.1.0.tgz
unpacking source archive /nix/store/0wc2lbclh6mx8hi1sigqgx8fl46hsraj-import-local-3.1.0.tgz
unpacking source archive /nix/store/r09i5lyvcadrgj5d5nkh9ks8ac2zsx40-inflight-1.0.6.tgz
unpacking source archive /nix/store/azvzr4mg5gc3av5b7jr3wzs20ldjrkxz-inherits-2.0.4.tgz
unpacking source archive /nix/store/igdyhxlkzfwhh2qzxkify1jliyp15j0h-interpret-2.2.0.tgz
unpacking source archive /nix/store/6i5lwryg4x6whhb0pa4338nyhn0p183j-is-binary-path-2.1.0.tgz
unpacking source archive /nix/store/yam8q49r4w8sr3l10106xxv9w2rg03j8-is-core-module-2.9.0.tgz
unpacking source archive /nix/store/0zya2w1mz33lllixnkaf9jzn9i0is804-is-extglob-2.1.1.tgz
unpacking source archive /nix/store/dxgvyszsccqvypkbxm8s6k7zx7s061s5-is-fullwidth-code-point-2.0.0.tgz
unpacking source archive /nix/store/80s4qfrr9bl6mykkgv704wrcdkammv1d-is-glob-4.0.3.tgz
unpacking source archive /nix/store/2w1ddv53m3y0dh5x352aj7f9bi3bw2yn-is-number-7.0.0.tgz
unpacking source archive /nix/store/vgyhl3vawcigf1n7vqjx5k9p616zbg1x-is-plain-obj-2.1.0.tgz
unpacking source archive /nix/store/mym3xfamsi2xhps48zaxa22wp8rz16zz-is-plain-object-2.0.4.tgz
unpacking source archive /nix/store/wyyz1fvik77wpyli3lpcv35kqz73lhsf-is-stream-2.0.1.tgz
unpacking source archive /nix/store/ifdcbbmss10wswl4sdnzqlq8nx9rbsjq-isarray-0.0.1.tgz
unpacking source archive /nix/store/0rqj4g33lm6dszcs6fblpzjcjggqlf97-isexe-2.0.0.tgz
unpacking source archive /nix/store/z36jx41vd3fz2b7is4pkk05irp5s6bfh-isobject-3.0.1.tgz
unpacking source archive /nix/store/66l0axhp7clqq3kbgmx7mpb28mx172cd-jest-worker-27.5.1.tgz
unpacking source archive /nix/store/9i9dqgkr7y57s903zffc75yry514c012-js-yaml-4.0.0.tgz
unpacking source archive /nix/store/m59zskmiy0rdqi7vzi45sjmimv33hlyv-json-parse-even-better-errors-2.3.1.tgz
unpacking source archive /nix/store/qygc146r018a0dg6pq3y854fq75p7czq-json-schema-traverse-0.4.1.tgz
unpacking source archive /nix/store/yb8zi1cndcl142pk32g5g329y3rvhz7v-json5-2.2.1.tgz
unpacking source archive /nix/store/vx2x6iq6pxnhxhn13p9x5sj2sqkgm16y-kind-of-6.0.3.tgz
unpacking source archive /nix/store/kxr2k14n7v5lln5d3cn9vx40gi1339k9-leven-3.1.0.tgz
unpacking source archive /nix/store/p44qhfv32dqhbqvr0jvs53hmqy9ak8i1-linkify-it-2.2.0.tgz
unpacking source archive /nix/store/bdmv5ax8g0vb4qb87rdb5dw9zvhhan44-loader-runner-4.3.0.tgz
unpacking source archive /nix/store/4l112cil00a933lppfwqn6mlq1xmmysd-loader-utils-2.0.2.tgz
unpacking source archive /nix/store/lafvjz4y5ss5c8rliayvhslqcra4wc3c-locate-path-6.0.0.tgz
unpacking source archive /nix/store/ri6ly9bl2nx3p9450n85f6rd4vwpd0ni-lodash-4.17.21.tgz
unpacking source archive /nix/store/h0agcwkhk85xxlx5k2kxhvzmykl4jyap-log-symbols-4.0.0.tgz
unpacking source archive /nix/store/fn9vj7k5mkmj1mp9z1r3ghgsyi84ajd2-lru-cache-6.0.0.tgz
unpacking source archive /nix/store/37kqhbk37c6lhmmrchn3j9rwpx743si2-markdown-it-10.0.0.tgz
unpacking source archive /nix/store/fplkrn7l023sj5dwn7z0s7mbcgjphla1-argparse-1.0.10.tgz
unpacking source archive /nix/store/wm9376m7zslmdwcg1dc045r95rksbyln-entities-2.0.3.tgz
unpacking source archive /nix/store/v4pc7jajjgfslgiwp5pvpgi7359cpnyw-mdurl-1.0.1.tgz
unpacking source archive /nix/store/xfc9j61zhh8v5v5cxa7k73vqszjrnnk9-memory-fs-0.5.0.tgz
unpacking source archive /nix/store/m0y86qjbllqgr9wprp3hk86sgwf6dhr6-isarray-1.0.0.tgz
unpacking source archive /nix/store/5par4h9y4c0ck9irv8hh3196m8w1n3nj-readable-stream-2.3.7.tgz
unpacking source archive /nix/store/aazscwmbmx7n91nx2rr118iq4a0a6h9v-safe-buffer-5.1.2.tgz
unpacking source archive /nix/store/hkdfsf6gmzslax6v0izh15aw9s6kw2zm-string_decoder-1.1.1.tgz
unpacking source archive /nix/store/3hai1yzsnp8k8hrsj2xsn9jmvvqmsnb1-memory-streams-0.1.3.tgz
unpacking source archive /nix/store/13yk1j5ahl04h0wqskfn4qrfiq0vz9k7-merge-stream-2.0.0.tgz
unpacking source archive /nix/store/c23rx0gda8hdyprypr7sdzqah24wpfni-micromatch-4.0.5.tgz
unpacking source archive /nix/store/4czhrmq7kqn41ygvizcwpd1szwjyr8w7-mime-1.6.0.tgz
unpacking source archive /nix/store/vkjhs473qph7i5qp95bfxpkr9q9xqr3g-mime-db-1.52.0.tgz
unpacking source archive /nix/store/a0jb5nv2xp90lgzpnjxwqkr2w2yf30hx-mime-types-2.1.35.tgz
unpacking source archive /nix/store/di1plf4gn9gwfmjxda985pylb0kmd5f7-mimic-fn-2.1.0.tgz
unpacking source archive /nix/store/9xm69v2r4kddrkdv7q8if4c4jyhpra0w-minimatch-3.0.4.tgz
unpacking source archive /nix/store/naznwwg5a1yr3i7brq60aayy3fnqfxcp-mocha-8.4.0.tgz
unpacking source archive /nix/store/nyjhgv4dh970fs5d125nbn7sc3dzxjzx-ms-2.1.3.tgz
unpacking source archive /nix/store/zx894hs6zsji6imh4xvmmryn8b46s44f-mute-stream-0.0.8.tgz
unpacking source archive /nix/store/ny54nhl7j6q0kjbkx1cca5jjn2098njs-nanoid-3.1.20.tgz
unpacking source archive /nix/store/6kx4jnx5zlaxjr8zpmhhjhfwxd8valb8-neo-async-2.6.2.tgz
unpacking source archive /nix/store/wpdpikf3kq1rv0n4djwiqqmqnnnkdyhq-node-releases-2.0.5.tgz
unpacking source archive /nix/store/0yxkfglccfvqx5rw4czb8hr22gcjw8nw-normalize-path-3.0.0.tgz
unpacking source archive /nix/store/fb6qbddflqb39xsl1z3zxlwc4aqlmzp7-npm-run-path-4.0.1.tgz
unpacking source archive /nix/store/k5gxfxzas046jr9qh3ii799gdx3sxc09-nth-check-2.1.1.tgz
unpacking source archive /nix/store/k48qwzwd8y51vdf0vwv36vghkmi5bfmg-object-inspect-1.12.2.tgz
unpacking source archive /nix/store/akk17n2zj1nk6x5imdrww3bd5zyw0qqq-once-1.4.0.tgz
unpacking source archive /nix/store/dv633lqr9bgss7zwd2ha6b11x9ck8ncb-onetime-5.1.2.tgz
unpacking source archive /nix/store/690l9y6xr7fvmvckaxlqh19p354kh01m-os-homedir-1.0.2.tgz
unpacking source archive /nix/store/m82hxbp211zlrx16jcrp86y4lhwhfpc4-os-tmpdir-1.0.2.tgz
unpacking source archive /nix/store/5di597pxka3kh3zaf60ajys8vk56id71-osenv-0.1.5.tgz
unpacking source archive /nix/store/ks57j9y239wa5vfrinianjm144pxbdc3-p-limit-3.1.0.tgz
unpacking source archive /nix/store/1ib6mbq0hb3jpiqhha534nvy9laq1ppz-p-locate-5.0.0.tgz
unpacking source archive /nix/store/jrr02ssqdn4in9nfrlm3wd1bkldbgqx8-p-try-2.2.0.tgz
unpacking source archive /nix/store/fsmfxa0b7j493j5pwdw997qydcjxd7xi-parse-semver-1.1.1.tgz
unpacking source archive /nix/store/li5455b8w7qi963fk6pyrrwpa8yi11m6-parse5-7.0.0.tgz
unpacking source archive /nix/store/3vvr2zzckvgrv96n9asb1qq47gqxcq64-parse5-htmlparser2-tree-adapter-7.0.0.tgz
unpacking source archive /nix/store/06g9x2c6l989i88mv89vh1jqm7b3kqql-path-exists-4.0.0.tgz
unpacking source archive /nix/store/glzgmzxghhvnmwir4ldcn2jg7xyhdsh2-path-is-absolute-1.0.1.tgz
unpacking source archive /nix/store/d8kym5mnyv01h6rw8gp3g8bipia3m2yk-path-key-3.1.1.tgz
unpacking source archive /nix/store/6g5nyrn5b42i9dpq1f5d60s1rci1mc56-path-parse-1.0.7.tgz
unpacking source archive /nix/store/pzd1z01jwd8n60rvazmms4mbmvmrx93j-pend-1.2.0.tgz
unpacking source archive /nix/store/4x397r32dg8h5mwb2x590lx17hpnrylw-picocolors-1.0.0.tgz
unpacking source archive /nix/store/j021j9wh2vddsp4iwy0pqq64nfxs9vfr-picomatch-2.3.1.tgz
unpacking source archive /nix/store/8q8hvzwy1rip2nvczf1bbgpq74qvyasq-pkg-dir-4.2.0.tgz
unpacking source archive /nix/store/pl92qvi9jf4jvikrpczdpkyhnbk96zzq-find-up-4.1.0.tgz
unpacking source archive /nix/store/j27qs0ddsfchl6h2wpcy4c2aagfq7lng-locate-path-5.0.0.tgz
unpacking source archive /nix/store/l37maw1p2ma5xn0n4rqiw3wahp6qz88j-p-limit-2.3.0.tgz
unpacking source archive /nix/store/iz220ajgdmwxqyr2vd8a5xv9q7z96170-p-locate-4.1.0.tgz
unpacking source archive /nix/store/cqb735d0x1imja100fk540rjdks3gva1-process-nextick-args-2.0.1.tgz
unpacking source archive /nix/store/wnbg8bn9y4zj2x60cr7nadmlgp81z2g4-prr-1.0.1.tgz
unpacking source archive /nix/store/z2miz6wmxdh97qw3z88d352rg11lzgf7-punycode-2.1.1.tgz
unpacking source archive /nix/store/bp37vznrhglb3a9b274nn7c0m1f6647r-qs-6.10.5.tgz
unpacking source archive /nix/store/cfyh2lan3bb004988gdqnmscqv4s5yrv-randombytes-2.1.0.tgz
unpacking source archive /nix/store/smpsd33pja13n4wlw803q1hwcgixm0af-read-1.0.7.tgz
unpacking source archive /nix/store/8qldpjiyqj4kwqcc2k1nbnv70s78vira-readable-stream-1.0.34.tgz
unpacking source archive /nix/store/9fv0c54cxlgxpmrqdwyiiak882wg3jkb-readdirp-3.5.0.tgz
unpacking source archive /nix/store/bf28hls66dn6w1w14kg6asmqw0mpr51f-rechoir-0.7.1.tgz
unpacking source archive /nix/store/9wrfqqh6wgr1h5wh9k22qqdfd5480d7v-require-directory-2.1.1.tgz
unpacking source archive /nix/store/08p8x0xp0ayl9bykf1yfkxds4kkxan2m-resolve-1.22.0.tgz
unpacking source archive /nix/store/6lf8b0i0h0vc58l0gnrxlxps8j66bysi-resolve-cwd-3.0.0.tgz
unpacking source archive /nix/store/nfjg2w700c2c3j4im989k5zw95fiwka1-resolve-from-5.0.0.tgz
unpacking source archive /nix/store/9cnrb44a4pgbfjpnc9v1045972vnndmw-safe-buffer-5.2.1.tgz
unpacking source archive /nix/store/vvf6761i8c0rxmv74904rnq45nqvyf9r-schema-utils-3.1.1.tgz
unpacking source archive /nix/store/gll14kwxsz9ggfhngafafh64rv4a02fr-semver-5.7.1.tgz
unpacking source archive /nix/store/8s5ikasl9hnp0k4i55xl93gz940n3lx8-serialize-javascript-5.0.1.tgz
unpacking source archive /nix/store/wndv6r0gmi69jprv8scjdqjk4v5zd0bp-shallow-clone-3.0.1.tgz
unpacking source archive /nix/store/li7c3f8qm89dsvjblpyh6kx8jvqlww1n-shebang-command-2.0.0.tgz
unpacking source archive /nix/store/q0rf687z1s5far9q6dmcjbx4y2r4mgqh-shebang-regex-3.0.0.tgz
unpacking source archive /nix/store/khbmvk8rv5rjhdvjladn05r6dar24lvm-side-channel-1.0.4.tgz
unpacking source archive /nix/store/f4yisz2g5njij0hdaflbmx88yw4s2pg7-signal-exit-3.0.7.tgz
unpacking source archive /nix/store/p0pjjdrnxxbjpggssnnisrah2yhi4k0f-source-map-0.6.1.tgz
unpacking source archive /nix/store/f2npq6chv18gmm6k9nnwpkfh6mlwsfhj-source-map-support-0.5.21.tgz
unpacking source archive /nix/store/ifminfmdnsyyinwsfk7c6l2m9zcx24qi-sprintf-js-1.0.3.tgz
unpacking source archive /nix/store/hd4y4kmzha2iapdp7s6air0aidvd5jwm-string-argv-0.3.1.tgz
unpacking source archive /nix/store/2scfk50vq38cidvbv6j0kj86i0zxsx5k-string-width-2.1.1.tgz
unpacking source archive /nix/store/4bv0cpw1rpc87rd0xl11lkjyd3kmrr8c-string_decoder-0.10.31.tgz
unpacking source archive /nix/store/kbb461ljysngpa4v2w32wvbf2rzy46mg-strip-ansi-4.0.0.tgz
unpacking source archive /nix/store/lncgcgqqwp8jyxnjnj7kzzkcx0lkryvb-strip-final-newline-2.0.0.tgz
unpacking source archive /nix/store/sry1mqg54i2wa52ymyj5dgqj10rwiaz1-strip-json-comments-3.1.1.tgz
unpacking source archive /nix/store/ypi7v1jhy53rah0bkw8lzynm5jyaxhd0-supports-color-8.1.1.tgz
unpacking source archive /nix/store/q82f3rj3n5skyz0ixjajyncdi0400czj-supports-preserve-symlinks-flag-1.0.0.tgz
unpacking source archive /nix/store/57njxd2xiw9vy5bgzwmp3w9ywwl0dp93-tapable-2.2.1.tgz
unpacking source archive /nix/store/z1wr69phn99ns3mqwzxwpwbzj67rwmy2-terser-5.14.0.tgz
unpacking source archive /nix/store/bp6kn4i1yqhiilnb3qmc1schigs8mj27-commander-2.20.3.tgz
unpacking source archive /nix/store/kd0fj21qnn1y1cfmgsawjx0mkq1g5iq6-terser-webpack-plugin-5.3.3.tgz
unpacking source archive /nix/store/d9w6l2fhd512n720556676dy6qhb4s0h-serialize-javascript-6.0.0.tgz
unpacking source archive /nix/store/sabnxcyk29j1p4bf4zi9hvg6a5mwls8s-tmp-0.0.29.tgz
unpacking source archive /nix/store/hsszqss774hv4a8w5l85k75l9d6dm932-to-regex-range-5.0.1.tgz
unpacking source archive /nix/store/mal1hyd0z60a72k97wn1qmzxh6ixaxjf-ts-loader-8.4.0.tgz
unpacking source archive /nix/store/99rhaz04m5ynassqy68kar9qm9j1a096-enhanced-resolve-4.5.0.tgz
unpacking source archive /nix/store/pfq55l794l0cgvdi49q3xmlzyy6df4rn-semver-7.3.7.tgz
unpacking source archive /nix/store/80gdkm6mh1kra5i0611qwhl0vmgk3did-tapable-1.1.3.tgz
unpacking source archive /nix/store/3c3gjhpj0f0w70n97c2q0b1s609mmjg0-tslib-2.4.0.tgz
unpacking source archive /nix/store/mxm53m5hbgcrhmv3112jfijj7dzyr4x8-tunnel-0.0.6.tgz
unpacking source archive /nix/store/hd0hifz9jsmhxf4fnfhf9474x0671gdq-typed-rest-client-1.8.9.tgz
unpacking source archive /nix/store/dgmqm9pivl1z2sr8c6rbl9vsxmd45dxr-typescript-4.7.3.tgz
unpacking source archive /nix/store/2lig6f4alk5vvl7ycz9yazy1mckddp6l-uc.micro-1.0.6.tgz
unpacking source archive /nix/store/50p0gcgw8g5j84yya159xpgfn71p1f3i-underscore-1.13.4.tgz
unpacking source archive /nix/store/j0x8f0sm1k9danimblbxwscffkg75z04-uri-js-4.4.1.tgz
unpacking source archive /nix/store/jkkvdg8d668jcwka3sk4gs15krpspl28-url-join-1.1.0.tgz
unpacking source archive /nix/store/35w0c1f0rw19x6p1b4b9lvbc3x23w8cs-util-deprecate-1.0.2.tgz
unpacking source archive /nix/store/nz7bfwxrh6iri0wmzln7j64zdzqcs731-vsce-1.88.0.tgz
unpacking source archive /nix/store/03kmg89247yjd52b2c4jhsm37rs703rn-ansi-styles-3.2.1.tgz
unpacking source archive /nix/store/pxw9nmkd3jyx7sdbkwd509i2y1sq4hsg-chalk-2.4.2.tgz
unpacking source archive /nix/store/5hkvvgzr3vmwq1c8fsdhbabnyymk0gds-color-convert-1.9.3.tgz
unpacking source archive /nix/store/l0xf7qzqbnpcvhq2640w8m4daapigcf1-color-name-1.1.3.tgz
unpacking source archive /nix/store/8b79fd5drada73db22bfcf9w6xcx0zgi-escape-string-regexp-1.0.5.tgz
unpacking source archive /nix/store/4k5gfwz4b9q6dbdpwfc1x4d07bf5cqyv-has-flag-3.0.0.tgz
unpacking source archive /nix/store/rqnp3mxxf03pnvnm7rd7vkz04gqmki3h-supports-color-5.5.0.tgz
unpacking source archive /nix/store/cxb5w0qgy06yr2xjmczi2w6mvi9dmnmv-vscode-debugadapter-testsupport-1.51.0.tgz
unpacking source archive /nix/store/cm1n3qss87sda5j8y3hxr6jlamr2zb0d-vscode-debugprotocol-1.51.0.tgz
unpacking source archive /nix/store/jdbwcrrxw4ls3yqy1gfp58nsyyqkqhlc-watchpack-2.4.0.tgz
unpacking source archive /nix/store/syh3r8bh3a7lqqcz8ygp4a0613qmjadk-webpack-5.73.0.tgz
unpacking source archive /nix/store/8z9db5qa420xvdkgdw8s27w8pp0gyv0v-webpack-cli-4.9.2.tgz
unpacking source archive /nix/store/i837601rviy35z125aghdz94abnd92h2-commander-7.2.0.tgz
unpacking source archive /nix/store/3jfv8rrsbha5dxvyj2g6c9fs92lwin1p-webpack-merge-5.8.0.tgz
unpacking source archive /nix/store/w9x1wl0siz6yisrk93h364i6rndxfahi-webpack-sources-3.2.3.tgz
unpacking source archive /nix/store/q3di9fqm41k5rblajcf0g3gvka3i7p6q-which-2.0.2.tgz
unpacking source archive /nix/store/4aqg86gbd2zwrhpm4gvik9ab7w33pnc6-wide-align-1.1.3.tgz
unpacking source archive /nix/store/zqg7pc4gwi8dqchg9zkzyklfvmmlrq1i-wildcard-2.0.0.tgz
unpacking source archive /nix/store/j2lz063f6j2bkqbb6rlf2g54pwq41idc-workerpool-6.1.0.tgz
unpacking source archive /nix/store/fdvxnxyk8w9ksx3ng0ls4c6ghsjyxj6l-wrap-ansi-7.0.0.tgz
unpacking source archive /nix/store/8nki2h7k7l072lb9qjvxp5288r9330rd-ansi-regex-5.0.1.tgz
unpacking source archive /nix/store/qljbmfymxj03klasr9wmx2n3h82amrib-is-fullwidth-code-point-3.0.0.tgz
unpacking source archive /nix/store/bvchkm8h5kvnhjg4z75f9qz4j0x9spvs-string-width-4.2.3.tgz
unpacking source archive /nix/store/bws5ahf4h8l5j70ickz47aa94ymx3n8f-strip-ansi-6.0.1.tgz
unpacking source archive /nix/store/wa4iwdsy5dsa4fpgkmfb3wbkln886im5-wrappy-1.0.2.tgz
unpacking source archive /nix/store/fsipg6q33kl9s8dw2jrlb4j9ng8yz869-y18n-5.0.8.tgz
unpacking source archive /nix/store/4aznbgn0ysywd3yxbhnan1x9mzn4lvq0-yallist-4.0.0.tgz
unpacking source archive /nix/store/l42pkn94n696i8h088vw21n8xmrcij98-yaml-1.10.2.tgz
unpacking source archive /nix/store/yig6p97ds3dk4w1i6gmv0a035gl9kn4k-yargs-16.2.0.tgz
unpacking source archive /nix/store/8nki2h7k7l072lb9qjvxp5288r9330rd-ansi-regex-5.0.1.tgz
unpacking source archive /nix/store/qljbmfymxj03klasr9wmx2n3h82amrib-is-fullwidth-code-point-3.0.0.tgz
unpacking source archive /nix/store/bvchkm8h5kvnhjg4z75f9qz4j0x9spvs-string-width-4.2.3.tgz
unpacking source archive /nix/store/bws5ahf4h8l5j70ickz47aa94ymx3n8f-strip-ansi-6.0.1.tgz
unpacking source archive /nix/store/qfra4hs181g5grby0nny1n46v6y3yy88-yargs-parser-20.2.4.tgz
unpacking source archive /nix/store/11q7g9ll7b0bxiscd7fgk2rppswsnnr8-yargs-unparser-2.0.0.tgz
unpacking source archive /nix/store/ldjjxy75frr4acjywaggs00mpdpqzvc2-yauzl-2.10.0.tgz
unpacking source archive /nix/store/ypa2rzw44lwqsz6ii8a97xkn185n3rfg-yazl-2.5.1.tgz
unpacking source archive /nix/store/5jjnyqgfp65dbxwpz1l1x9xy8k9qh2yb-yocto-queue-0.1.0.tgz
pinpointing versions of dependencies...
WARNING: cannot pinpoint dependency: @vscode/debugprotocol, context: /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb
WARNING: cannot pinpoint dependency: @vscode/debugadapter-testsupport, context: /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb
patching script interpreter paths in .
./vscode-lldb/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node"
./vscode-lldb/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node"
./vscode-lldb/node_modules/markdown-it/bin/markdown-it.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node"
./vscode-lldb/node_modules/import-local/fixtures/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node"
./vscode-lldb/node_modules/tmp/run-tests: interpreter directive changed from "#!/bin/sh" to "/nix/store/zwjm0gln1vk7x1akpyz0yxjsd1yc46gi-bash-5.1-p16/bin/sh"
./vscode-lldb/node_modules/tmp/cleanup.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/zwjm0gln1vk7x1akpyz0yxjsd1yc46gi-bash-5.1-p16/bin/sh"
./vscode-lldb/node_modules/ts-loader/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node"
./vscode-lldb/node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node"
./vscode-lldb/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node"
./vscode-lldb/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node"
./vscode-lldb/node_modules/errno/build.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node"
./vscode-lldb/node_modules/errno/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node"
./vscode-lldb/node_modules/mocha/bin/_mocha: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node"
./vscode-lldb/node_modules/mocha/bin/mocha: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node"
./vscode-lldb/node_modules/mocha/lib/cli/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node"
./vscode-lldb/node_modules/he/bin/he: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node"
./vscode-lldb/node_modules/flat/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node"
./vscode-lldb/node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node"
./vscode-lldb/node_modules/webpack-cli/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node"
./vscode-lldb/node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node"
./vscode-lldb/node_modules/vsce/out/vsce: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node"
./vscode-lldb/node_modules/mime/src/build.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node"
./vscode-lldb/node_modules/mime/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node"
./vscode-lldb/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node"
./vscode-lldb/node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node"
./vscode-lldb/node_modules/terser/bin/uglifyjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node"
./vscode-lldb/node_modules/terser/bin/terser: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node"
No package-lock.json file found, reconstructing...
Adding metadata fields to: node_modules/@discoveryjs/json-ext/package.json
Adding metadata fields to: node_modules/@jridgewell/gen-mapping/package.json
Adding metadata fields to: node_modules/@jridgewell/resolve-uri/package.json
Adding metadata fields to: node_modules/@jridgewell/set-array/package.json
Adding metadata fields to: node_modules/@jridgewell/source-map/package.json
Adding metadata fields to: node_modules/@jridgewell/sourcemap-codec/package.json
Adding metadata fields to: node_modules/@jridgewell/trace-mapping/package.json
Adding metadata fields to: node_modules/@types/eslint/package.json
Adding metadata fields to: node_modules/@types/eslint-scope/package.json
Adding metadata fields to: node_modules/@types/estree/package.json
Adding metadata fields to: node_modules/@types/json-schema/package.json
Adding metadata fields to: node_modules/@types/mocha/package.json
Adding metadata fields to: node_modules/@types/node/package.json
Adding metadata fields to: node_modules/@types/vscode/package.json
Adding metadata fields to: node_modules/@types/yauzl/package.json
Adding metadata fields to: node_modules/@ungap/promise-all-settled/package.json
Adding metadata fields to: node_modules/@webassemblyjs/ast/package.json
Adding metadata fields to: node_modules/@webassemblyjs/floating-point-hex-parser/package.json
Adding metadata fields to: node_modules/@webassemblyjs/helper-api-error/package.json
Adding metadata fields to: node_modules/@webassemblyjs/helper-buffer/package.json
Adding metadata fields to: node_modules/@webassemblyjs/helper-numbers/package.json
Adding metadata fields to: node_modules/@webassemblyjs/helper-wasm-bytecode/package.json
Adding metadata fields to: node_modules/@webassemblyjs/helper-wasm-section/package.json
Adding metadata fields to: node_modules/@webassemblyjs/ieee754/package.json
Adding metadata fields to: node_modules/@webassemblyjs/leb128/package.json
Adding metadata fields to: node_modules/@webassemblyjs/utf8/package.json
Adding metadata fields to: node_modules/@webassemblyjs/wasm-edit/package.json
Adding metadata fields to: node_modules/@webassemblyjs/wasm-gen/package.json
Adding metadata fields to: node_modules/@webassemblyjs/wasm-opt/package.json
Adding metadata fields to: node_modules/@webassemblyjs/wasm-parser/package.json
Adding metadata fields to: node_modules/@webassemblyjs/wast-printer/package.json
Adding metadata fields to: node_modules/@webpack-cli/configtest/package.json
Adding metadata fields to: node_modules/@webpack-cli/info/package.json
Adding metadata fields to: node_modules/@webpack-cli/serve/package.json
Adding metadata fields to: node_modules/@xtuc/ieee754/package.json
Adding metadata fields to: node_modules/@xtuc/long/package.json
Adding metadata fields to: node_modules/acorn/package.json
Adding metadata fields to: node_modules/acorn-import-assertions/package.json
Adding metadata fields to: node_modules/ajv/package.json
Adding metadata fields to: node_modules/ajv-keywords/package.json
Adding metadata fields to: node_modules/ansi-colors/package.json
Adding metadata fields to: node_modules/ansi-regex/package.json
Adding metadata fields to: node_modules/ansi-styles/package.json
Adding metadata fields to: node_modules/anymatch/package.json
Adding metadata fields to: node_modules/argparse/package.json
Adding metadata fields to: node_modules/azure-devops-node-api/package.json
Adding metadata fields to: node_modules/balanced-match/package.json
Adding metadata fields to: node_modules/big.js/package.json
Adding metadata fields to: node_modules/binary-extensions/package.json
Adding metadata fields to: node_modules/boolbase/package.json
Adding metadata fields to: node_modules/brace-expansion/package.json
Adding metadata fields to: node_modules/braces/package.json
Adding metadata fields to: node_modules/browser-stdout/package.json
Adding metadata fields to: node_modules/browserslist/package.json
Adding metadata fields to: node_modules/buffer-crc32/package.json
Adding metadata fields to: node_modules/buffer-from/package.json
Adding metadata fields to: node_modules/call-bind/package.json
Adding metadata fields to: node_modules/camelcase/package.json
Adding metadata fields to: node_modules/caniuse-lite/package.json
Adding metadata fields to: node_modules/chalk/package.json
Adding metadata fields to: node_modules/chalk/node_modules/supports-color/package.json
Adding metadata fields to: node_modules/cheerio/package.json
Adding metadata fields to: node_modules/cheerio-select/package.json
Adding metadata fields to: node_modules/chokidar/package.json
Adding metadata fields to: node_modules/chrome-trace-event/package.json
Adding metadata fields to: node_modules/cliui/package.json
Adding metadata fields to: node_modules/cliui/node_modules/ansi-regex/package.json
Adding metadata fields to: node_modules/cliui/node_modules/is-fullwidth-code-point/package.json
Adding metadata fields to: node_modules/cliui/node_modules/string-width/package.json
Adding metadata fields to: node_modules/cliui/node_modules/strip-ansi/package.json
Adding metadata fields to: node_modules/clone-deep/package.json
Adding metadata fields to: node_modules/color-convert/package.json
Adding metadata fields to: node_modules/color-name/package.json
Adding metadata fields to: node_modules/colorette/package.json
Adding metadata fields to: node_modules/commander/package.json
Adding metadata fields to: node_modules/concat-map/package.json
Adding metadata fields to: node_modules/core-util-is/package.json
Adding metadata fields to: node_modules/cross-spawn/package.json
Adding metadata fields to: node_modules/css-select/package.json
Adding metadata fields to: node_modules/css-what/package.json
Adding metadata fields to: node_modules/debug/package.json
Adding metadata fields to: node_modules/debug/node_modules/ms/package.json
Adding metadata fields to: node_modules/decamelize/package.json
Adding metadata fields to: node_modules/denodeify/package.json
Adding metadata fields to: node_modules/diff/package.json
Adding metadata fields to: node_modules/dom-serializer/package.json
Adding metadata fields to: node_modules/domelementtype/package.json
Adding metadata fields to: node_modules/domhandler/package.json
Adding metadata fields to: node_modules/domutils/package.json
Adding metadata fields to: node_modules/electron-to-chromium/package.json
Adding metadata fields to: node_modules/emoji-regex/package.json
Adding metadata fields to: node_modules/emojis-list/package.json
Adding metadata fields to: node_modules/enhanced-resolve/package.json
Adding metadata fields to: node_modules/entities/package.json
Adding metadata fields to: node_modules/envinfo/package.json
Adding metadata fields to: node_modules/errno/package.json
Adding metadata fields to: node_modules/es-module-lexer/package.json
Adding metadata fields to: node_modules/escalade/package.json
Adding metadata fields to: node_modules/escape-string-regexp/package.json
Adding metadata fields to: node_modules/eslint-scope/package.json
Adding metadata fields to: node_modules/esrecurse/package.json
Adding metadata fields to: node_modules/esrecurse/node_modules/estraverse/package.json
Adding metadata fields to: node_modules/estraverse/package.json
Adding metadata fields to: node_modules/events/package.json
Adding metadata fields to: node_modules/execa/package.json
Adding metadata fields to: node_modules/fast-deep-equal/package.json
Adding metadata fields to: node_modules/fast-json-stable-stringify/package.json
Adding metadata fields to: node_modules/fastest-levenshtein/package.json
Adding metadata fields to: node_modules/fd-slicer/package.json
Adding metadata fields to: node_modules/fill-range/package.json
Adding metadata fields to: node_modules/find-up/package.json
Adding metadata fields to: node_modules/flat/package.json
Adding metadata fields to: node_modules/fs.realpath/package.json
Adding metadata fields to: node_modules/fsevents/package.json
Adding metadata fields to: node_modules/function-bind/package.json
Adding metadata fields to: node_modules/get-caller-file/package.json
Adding metadata fields to: node_modules/get-intrinsic/package.json
Adding metadata fields to: node_modules/get-stream/package.json
Adding metadata fields to: node_modules/glob/package.json
Adding metadata fields to: node_modules/glob-parent/package.json
Adding metadata fields to: node_modules/glob-to-regexp/package.json
Adding metadata fields to: node_modules/graceful-fs/package.json
Adding metadata fields to: node_modules/growl/package.json
Adding metadata fields to: node_modules/has/package.json
Adding metadata fields to: node_modules/has-flag/package.json
Adding metadata fields to: node_modules/has-symbols/package.json
Adding metadata fields to: node_modules/he/package.json
Adding metadata fields to: node_modules/htmlparser2/package.json
Adding metadata fields to: node_modules/human-signals/package.json
Adding metadata fields to: node_modules/import-local/package.json
Adding metadata fields to: node_modules/inflight/package.json
Adding metadata fields to: node_modules/inherits/package.json
Adding metadata fields to: node_modules/interpret/package.json
Adding metadata fields to: node_modules/is-binary-path/package.json
Adding metadata fields to: node_modules/is-core-module/package.json
Adding metadata fields to: node_modules/is-extglob/package.json
Adding metadata fields to: node_modules/is-fullwidth-code-point/package.json
Adding metadata fields to: node_modules/is-glob/package.json
Adding metadata fields to: node_modules/is-number/package.json
Adding metadata fields to: node_modules/is-plain-obj/package.json
Adding metadata fields to: node_modules/is-plain-object/package.json
Adding metadata fields to: node_modules/is-stream/package.json
Adding metadata fields to: node_modules/isarray/package.json
Adding metadata fields to: node_modules/isexe/package.json
Adding metadata fields to: node_modules/isobject/package.json
Adding metadata fields to: node_modules/jest-worker/package.json
Adding metadata fields to: node_modules/js-yaml/package.json
Adding metadata fields to: node_modules/json-parse-even-better-errors/package.json
Adding metadata fields to: node_modules/json-schema-traverse/package.json
Adding metadata fields to: node_modules/json5/package.json
Adding metadata fields to: node_modules/kind-of/package.json
Adding metadata fields to: node_modules/leven/package.json
Adding metadata fields to: node_modules/linkify-it/package.json
Adding metadata fields to: node_modules/loader-runner/package.json
Adding metadata fields to: node_modules/loader-utils/package.json
Adding metadata fields to: node_modules/locate-path/package.json
Adding metadata fields to: node_modules/lodash/package.json
Adding metadata fields to: node_modules/log-symbols/package.json
Adding metadata fields to: node_modules/lru-cache/package.json
Adding metadata fields to: node_modules/markdown-it/package.json
Adding metadata fields to: node_modules/markdown-it/node_modules/argparse/package.json
Adding metadata fields to: node_modules/markdown-it/node_modules/entities/package.json
Adding metadata fields to: node_modules/mdurl/package.json
Adding metadata fields to: node_modules/memory-fs/package.json
Adding metadata fields to: node_modules/memory-fs/node_modules/isarray/package.json
Adding metadata fields to: node_modules/memory-fs/node_modules/readable-stream/package.json
Adding metadata fields to: node_modules/memory-fs/node_modules/safe-buffer/package.json
Adding metadata fields to: node_modules/memory-fs/node_modules/string_decoder/package.json
Adding metadata fields to: node_modules/memory-streams/package.json
Adding metadata fields to: node_modules/merge-stream/package.json
Adding metadata fields to: node_modules/micromatch/package.json
Adding metadata fields to: node_modules/mime/package.json
Adding metadata fields to: node_modules/mime-db/package.json
Adding metadata fields to: node_modules/mime-types/package.json
Adding metadata fields to: node_modules/mimic-fn/package.json
Adding metadata fields to: node_modules/minimatch/package.json
Adding metadata fields to: node_modules/mocha/package.json
Adding metadata fields to: node_modules/ms/package.json
Adding metadata fields to: node_modules/mute-stream/package.json
Adding metadata fields to: node_modules/nanoid/package.json
Adding metadata fields to: node_modules/neo-async/package.json
Adding metadata fields to: node_modules/node-releases/package.json
Adding metadata fields to: node_modules/normalize-path/package.json
Adding metadata fields to: node_modules/npm-run-path/package.json
Adding metadata fields to: node_modules/nth-check/package.json
Adding metadata fields to: node_modules/object-inspect/package.json
Adding metadata fields to: node_modules/once/package.json
Adding metadata fields to: node_modules/onetime/package.json
Adding metadata fields to: node_modules/os-homedir/package.json
Adding metadata fields to: node_modules/os-tmpdir/package.json
Adding metadata fields to: node_modules/osenv/package.json
Adding metadata fields to: node_modules/p-limit/package.json
Adding metadata fields to: node_modules/p-locate/package.json
Adding metadata fields to: node_modules/p-try/package.json
Adding metadata fields to: node_modules/parse-semver/package.json
Adding metadata fields to: node_modules/parse5/package.json
Adding metadata fields to: node_modules/parse5-htmlparser2-tree-adapter/package.json
Adding metadata fields to: node_modules/path-exists/package.json
Adding metadata fields to: node_modules/path-is-absolute/package.json
Adding metadata fields to: node_modules/path-key/package.json
Adding metadata fields to: node_modules/path-parse/package.json
Adding metadata fields to: node_modules/pend/package.json
Adding metadata fields to: node_modules/picocolors/package.json
Adding metadata fields to: node_modules/picomatch/package.json
Adding metadata fields to: node_modules/pkg-dir/package.json
Adding metadata fields to: node_modules/pkg-dir/node_modules/find-up/package.json
Adding metadata fields to: node_modules/pkg-dir/node_modules/locate-path/package.json
Adding metadata fields to: node_modules/pkg-dir/node_modules/p-limit/package.json
Adding metadata fields to: node_modules/pkg-dir/node_modules/p-locate/package.json
Adding metadata fields to: node_modules/process-nextick-args/package.json
Adding metadata fields to: node_modules/prr/package.json
Adding metadata fields to: node_modules/punycode/package.json
Adding metadata fields to: node_modules/qs/package.json
Adding metadata fields to: node_modules/randombytes/package.json
Adding metadata fields to: node_modules/read/package.json
Adding metadata fields to: node_modules/readable-stream/package.json
Adding metadata fields to: node_modules/readdirp/package.json
Adding metadata fields to: node_modules/rechoir/package.json
Adding metadata fields to: node_modules/require-directory/package.json
Adding metadata fields to: node_modules/resolve/package.json
Adding metadata fields to: node_modules/resolve-cwd/package.json
Adding metadata fields to: node_modules/resolve-from/package.json
Adding metadata fields to: node_modules/safe-buffer/package.json
Adding metadata fields to: node_modules/schema-utils/package.json
Adding metadata fields to: node_modules/semver/package.json
Adding metadata fields to: node_modules/serialize-javascript/package.json
Adding metadata fields to: node_modules/shallow-clone/package.json
Adding metadata fields to: node_modules/shebang-command/package.json
Adding metadata fields to: node_modules/shebang-regex/package.json
Adding metadata fields to: node_modules/side-channel/package.json
Adding metadata fields to: node_modules/signal-exit/package.json
Adding metadata fields to: node_modules/source-map/package.json
Adding metadata fields to: node_modules/source-map-support/package.json
Adding metadata fields to: node_modules/sprintf-js/package.json
Adding metadata fields to: node_modules/string-argv/package.json
Adding metadata fields to: node_modules/string-width/package.json
Adding metadata fields to: node_modules/string_decoder/package.json
Adding metadata fields to: node_modules/strip-ansi/package.json
Adding metadata fields to: node_modules/strip-final-newline/package.json
Adding metadata fields to: node_modules/strip-json-comments/package.json
Adding metadata fields to: node_modules/supports-color/package.json
Adding metadata fields to: node_modules/supports-preserve-symlinks-flag/package.json
Adding metadata fields to: node_modules/tapable/package.json
Adding metadata fields to: node_modules/terser/package.json
Adding metadata fields to: node_modules/terser/node_modules/commander/package.json
Adding metadata fields to: node_modules/terser-webpack-plugin/package.json
Adding metadata fields to: node_modules/terser-webpack-plugin/node_modules/serialize-javascript/package.json
Adding metadata fields to: node_modules/tmp/package.json
Adding metadata fields to: node_modules/to-regex-range/package.json
Adding metadata fields to: node_modules/ts-loader/package.json
Adding metadata fields to: node_modules/ts-loader/node_modules/enhanced-resolve/package.json
Adding metadata fields to: node_modules/ts-loader/node_modules/semver/package.json
Adding metadata fields to: node_modules/ts-loader/node_modules/tapable/package.json
Adding metadata fields to: node_modules/tslib/package.json
Adding metadata fields to: node_modules/tunnel/package.json
Adding metadata fields to: node_modules/typed-rest-client/package.json
Adding metadata fields to: node_modules/typescript/package.json
Adding metadata fields to: node_modules/uc.micro/package.json
Adding metadata fields to: node_modules/underscore/package.json
Adding metadata fields to: node_modules/uri-js/package.json
Adding metadata fields to: node_modules/url-join/package.json
Adding metadata fields to: node_modules/util-deprecate/package.json
Adding metadata fields to: node_modules/vsce/package.json
Adding metadata fields to: node_modules/vsce/node_modules/ansi-styles/package.json
Adding metadata fields to: node_modules/vsce/node_modules/chalk/package.json
Adding metadata fields to: node_modules/vsce/node_modules/color-convert/package.json
Adding metadata fields to: node_modules/vsce/node_modules/color-name/package.json
Adding metadata fields to: node_modules/vsce/node_modules/escape-string-regexp/package.json
Adding metadata fields to: node_modules/vsce/node_modules/has-flag/package.json
Adding metadata fields to: node_modules/vsce/node_modules/supports-color/package.json
Adding metadata fields to: node_modules/vscode-debugadapter-testsupport/package.json
Adding metadata fields to: node_modules/vscode-debugprotocol/package.json
Adding metadata fields to: node_modules/watchpack/package.json
Adding metadata fields to: node_modules/webpack/package.json
Adding metadata fields to: node_modules/webpack-cli/package.json
Adding metadata fields to: node_modules/webpack-cli/node_modules/commander/package.json
Adding metadata fields to: node_modules/webpack-merge/package.json
Adding metadata fields to: node_modules/webpack-sources/package.json
Adding metadata fields to: node_modules/which/package.json
Adding metadata fields to: node_modules/wide-align/package.json
Adding metadata fields to: node_modules/wildcard/package.json
Adding metadata fields to: node_modules/workerpool/package.json
Adding metadata fields to: node_modules/wrap-ansi/package.json
Adding metadata fields to: node_modules/wrap-ansi/node_modules/ansi-regex/package.json
Adding metadata fields to: node_modules/wrap-ansi/node_modules/is-fullwidth-code-point/package.json
Adding metadata fields to: node_modules/wrap-ansi/node_modules/string-width/package.json
Adding metadata fields to: node_modules/wrap-ansi/node_modules/strip-ansi/package.json
Adding metadata fields to: node_modules/wrappy/package.json
Adding metadata fields to: node_modules/y18n/package.json
Adding metadata fields to: node_modules/yallist/package.json
Adding metadata fields to: node_modules/yaml/package.json
Adding metadata fields to: node_modules/yargs/package.json
Adding metadata fields to: node_modules/yargs/node_modules/ansi-regex/package.json
Adding metadata fields to: node_modules/yargs/node_modules/is-fullwidth-code-point/package.json
Adding metadata fields to: node_modules/yargs/node_modules/string-width/package.json
Adding metadata fields to: node_modules/yargs/node_modules/strip-ansi/package.json
Adding metadata fields to: node_modules/yargs-parser/package.json
Adding metadata fields to: node_modules/yargs-unparser/package.json
Adding metadata fields to: node_modules/yauzl/package.json
Adding metadata fields to: node_modules/yazl/package.json
Adding metadata fields to: node_modules/yocto-queue/package.json
string-argv@0.3.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/string-argv
yaml@1.10.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/yaml
yauzl@2.10.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/yauzl
fd-slicer@1.1.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/fd-slicer
pend@1.2.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/pend
buffer-crc32@0.2.13 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/buffer-crc32
@types/vscode@1.67.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@types/vscode
@types/node@8.10.66 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@types/node
@types/mocha@7.0.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@types/mocha
@types/yauzl@2.10.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@types/yauzl
typescript@4.7.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/typescript
mocha@8.4.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/mocha
@ungap/promise-all-settled@1.1.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@ungap/promise-all-settled
ansi-colors@4.1.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/ansi-colors
browser-stdout@1.3.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/browser-stdout
chokidar@3.5.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/chokidar
anymatch@3.1.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/anymatch
normalize-path@3.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/normalize-path
picomatch@2.3.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/picomatch
braces@3.0.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/braces
fill-range@7.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/fill-range
to-regex-range@5.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/to-regex-range
is-number@7.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/is-number
glob-parent@5.1.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/glob-parent
is-glob@4.0.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/is-glob
is-extglob@2.1.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/is-extglob
is-binary-path@2.1.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/is-binary-path
binary-extensions@2.2.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/binary-extensions
readdirp@3.5.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/readdirp
debug@4.3.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/debug
ms@2.1.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/debug/node_modules/ms
diff@5.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/diff
escape-string-regexp@4.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/escape-string-regexp
find-up@5.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/find-up
locate-path@6.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/locate-path
p-locate@5.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/p-locate
p-limit@3.1.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/p-limit
yocto-queue@0.1.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/yocto-queue
path-exists@4.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/path-exists
glob@7.1.6 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/glob
fs.realpath@1.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/fs.realpath
inflight@1.0.6 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/inflight
once@1.4.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/once
wrappy@1.0.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/wrappy
inherits@2.0.4 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/inherits
minimatch@3.0.4 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/minimatch
brace-expansion@1.1.11 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/brace-expansion
balanced-match@1.0.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/balanced-match
concat-map@0.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/concat-map
path-is-absolute@1.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/path-is-absolute
growl@1.10.5 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/growl
he@1.2.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/he
js-yaml@4.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/js-yaml
argparse@2.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/argparse
log-symbols@4.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/log-symbols
chalk@4.1.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/chalk
ansi-styles@4.3.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/ansi-styles
color-convert@2.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/color-convert
color-name@1.1.4 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/color-name
supports-color@7.2.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/chalk/node_modules/supports-color
has-flag@4.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/has-flag
ms@2.1.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/ms
nanoid@3.1.20 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/nanoid
serialize-javascript@5.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/serialize-javascript
randombytes@2.1.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/randombytes
safe-buffer@5.2.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/safe-buffer
strip-json-comments@3.1.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/strip-json-comments
supports-color@8.1.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/supports-color
which@2.0.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/which
isexe@2.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/isexe
wide-align@1.1.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/wide-align
string-width@2.1.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/string-width
is-fullwidth-code-point@2.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/is-fullwidth-code-point
strip-ansi@4.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/strip-ansi
ansi-regex@3.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/ansi-regex
workerpool@6.1.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/workerpool
yargs@16.2.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/yargs
cliui@7.0.4 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/cliui
string-width@4.2.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/cliui/node_modules/string-width
emoji-regex@8.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/emoji-regex
is-fullwidth-code-point@3.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/cliui/node_modules/is-fullwidth-code-point
strip-ansi@6.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/cliui/node_modules/strip-ansi
ansi-regex@5.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/cliui/node_modules/ansi-regex
wrap-ansi@7.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/wrap-ansi
string-width@4.2.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/wrap-ansi/node_modules/string-width
is-fullwidth-code-point@3.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/wrap-ansi/node_modules/is-fullwidth-code-point
strip-ansi@6.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/wrap-ansi/node_modules/strip-ansi
ansi-regex@5.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/wrap-ansi/node_modules/ansi-regex
escalade@3.1.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/escalade
get-caller-file@2.0.5 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/get-caller-file
require-directory@2.1.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/require-directory
string-width@4.2.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/yargs/node_modules/string-width
is-fullwidth-code-point@3.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/yargs/node_modules/is-fullwidth-code-point
strip-ansi@6.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/yargs/node_modules/strip-ansi
ansi-regex@5.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/yargs/node_modules/ansi-regex
y18n@5.0.8 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/y18n
yargs-parser@20.2.4 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/yargs-parser
yargs-unparser@2.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/yargs-unparser
camelcase@6.3.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/camelcase
decamelize@4.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/decamelize
flat@5.0.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/flat
is-plain-obj@2.1.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/is-plain-obj
source-map-support@0.5.21 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/source-map-support
buffer-from@1.1.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/buffer-from
source-map@0.6.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/source-map
vsce@1.88.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/vsce
azure-devops-node-api@10.2.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/azure-devops-node-api
tunnel@0.0.6 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/tunnel
typed-rest-client@1.8.9 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/typed-rest-client
qs@6.10.5 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/qs
side-channel@1.0.4 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/side-channel
call-bind@1.0.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/call-bind
function-bind@1.1.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/function-bind
get-intrinsic@1.1.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/get-intrinsic
has@1.0.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/has
has-symbols@1.0.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/has-symbols
object-inspect@1.12.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/object-inspect
underscore@1.13.4 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/underscore
chalk@2.4.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/vsce/node_modules/chalk
ansi-styles@3.2.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/vsce/node_modules/ansi-styles
color-convert@1.9.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/vsce/node_modules/color-convert
color-name@1.1.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/vsce/node_modules/color-name
escape-string-regexp@1.0.5 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/vsce/node_modules/escape-string-regexp
supports-color@5.5.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/vsce/node_modules/supports-color
has-flag@3.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/vsce/node_modules/has-flag
cheerio@1.0.0-rc.11 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/cheerio
cheerio-select@2.1.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/cheerio-select
boolbase@1.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/boolbase
css-select@5.1.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/css-select
css-what@6.1.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/css-what
domhandler@5.0.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/domhandler
domelementtype@2.3.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/domelementtype
domutils@3.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/domutils
dom-serializer@2.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/dom-serializer
entities@4.3.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/entities
nth-check@2.1.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/nth-check
htmlparser2@8.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/htmlparser2
parse5@7.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/parse5
parse5-htmlparser2-tree-adapter@7.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/parse5-htmlparser2-tree-adapter
tslib@2.4.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/tslib
commander@6.2.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/commander
denodeify@1.2.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/denodeify
leven@3.1.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/leven
lodash@4.17.21 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/lodash
markdown-it@10.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/markdown-it
argparse@1.0.10 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/markdown-it/node_modules/argparse
sprintf-js@1.0.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/sprintf-js
entities@2.0.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/markdown-it/node_modules/entities
linkify-it@2.2.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/linkify-it
uc.micro@1.0.6 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/uc.micro
mdurl@1.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/mdurl
mime@1.6.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/mime
osenv@0.1.5 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/osenv
os-homedir@1.0.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/os-homedir
os-tmpdir@1.0.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/os-tmpdir
parse-semver@1.1.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/parse-semver
semver@5.7.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/semver
read@1.0.7 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/read
mute-stream@0.0.8 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/mute-stream
tmp@0.0.29 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/tmp
url-join@1.1.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/url-join
yazl@2.5.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/yazl
webpack@5.73.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/webpack
@types/eslint-scope@3.7.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@types/eslint-scope
@types/eslint@8.4.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@types/eslint
@types/estree@0.0.51 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@types/estree
@types/json-schema@7.0.11 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@types/json-schema
@webassemblyjs/ast@1.11.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@webassemblyjs/ast
@webassemblyjs/helper-numbers@1.11.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@webassemblyjs/helper-numbers
@webassemblyjs/floating-point-hex-parser@1.11.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@webassemblyjs/floating-point-hex-parser
@webassemblyjs/helper-api-error@1.11.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@webassemblyjs/helper-api-error
@xtuc/long@4.2.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@xtuc/long
@webassemblyjs/helper-wasm-bytecode@1.11.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@webassemblyjs/helper-wasm-bytecode
@webassemblyjs/wasm-edit@1.11.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@webassemblyjs/wasm-edit
@webassemblyjs/helper-buffer@1.11.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@webassemblyjs/helper-buffer
@webassemblyjs/helper-wasm-section@1.11.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@webassemblyjs/helper-wasm-section
@webassemblyjs/wasm-gen@1.11.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@webassemblyjs/wasm-gen
@webassemblyjs/ieee754@1.11.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@webassemblyjs/ieee754
@xtuc/ieee754@1.2.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@xtuc/ieee754
@webassemblyjs/leb128@1.11.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@webassemblyjs/leb128
@webassemblyjs/utf8@1.11.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@webassemblyjs/utf8
@webassemblyjs/wasm-opt@1.11.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@webassemblyjs/wasm-opt
@webassemblyjs/wasm-parser@1.11.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@webassemblyjs/wasm-parser
@webassemblyjs/wast-printer@1.11.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@webassemblyjs/wast-printer
acorn@8.7.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/acorn
acorn-import-assertions@1.8.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/acorn-import-assertions
browserslist@4.20.4 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/browserslist
caniuse-lite@1.0.30001349 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/caniuse-lite
electron-to-chromium@1.4.147 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/electron-to-chromium
node-releases@2.0.5 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/node-releases
picocolors@1.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/picocolors
chrome-trace-event@1.0.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/chrome-trace-event
enhanced-resolve@5.9.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/enhanced-resolve
graceful-fs@4.2.10 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/graceful-fs
tapable@2.2.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/tapable
es-module-lexer@0.9.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/es-module-lexer
eslint-scope@5.1.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/eslint-scope
esrecurse@4.3.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/esrecurse
estraverse@5.3.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/esrecurse/node_modules/estraverse
estraverse@4.3.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/estraverse
events@3.3.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/events
glob-to-regexp@0.4.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/glob-to-regexp
json-parse-even-better-errors@2.3.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/json-parse-even-better-errors
loader-runner@4.3.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/loader-runner
mime-types@2.1.35 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/mime-types
mime-db@1.52.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/mime-db
neo-async@2.6.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/neo-async
schema-utils@3.1.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/schema-utils
ajv@6.12.6 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/ajv
fast-deep-equal@3.1.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/fast-deep-equal
fast-json-stable-stringify@2.1.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/fast-json-stable-stringify
json-schema-traverse@0.4.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/json-schema-traverse
uri-js@4.4.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/uri-js
punycode@2.1.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/punycode
ajv-keywords@3.5.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/ajv-keywords
terser-webpack-plugin@5.3.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/terser-webpack-plugin
@jridgewell/trace-mapping@0.3.13 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@jridgewell/trace-mapping
@jridgewell/resolve-uri@3.0.7 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@jridgewell/resolve-uri
@jridgewell/sourcemap-codec@1.4.13 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@jridgewell/sourcemap-codec
jest-worker@27.5.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/jest-worker
merge-stream@2.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/merge-stream
serialize-javascript@6.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/terser-webpack-plugin/node_modules/serialize-javascript
terser@5.14.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/terser
@jridgewell/source-map@0.3.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@jridgewell/source-map
@jridgewell/gen-mapping@0.3.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@jridgewell/gen-mapping
@jridgewell/set-array@1.1.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@jridgewell/set-array
commander@2.20.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/terser/node_modules/commander
watchpack@2.4.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/watchpack
webpack-sources@3.2.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/webpack-sources
webpack-cli@4.9.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/webpack-cli
@discoveryjs/json-ext@0.5.7 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@discoveryjs/json-ext
@webpack-cli/configtest@1.1.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@webpack-cli/configtest
@webpack-cli/info@1.4.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@webpack-cli/info
envinfo@7.8.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/envinfo
@webpack-cli/serve@1.6.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/@webpack-cli/serve
colorette@2.0.17 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/colorette
commander@7.2.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/webpack-cli/node_modules/commander
execa@5.1.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/execa
cross-spawn@7.0.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/cross-spawn
path-key@3.1.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/path-key
shebang-command@2.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/shebang-command
shebang-regex@3.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/shebang-regex
get-stream@6.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/get-stream
human-signals@2.1.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/human-signals
is-stream@2.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/is-stream
npm-run-path@4.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/npm-run-path
onetime@5.1.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/onetime
mimic-fn@2.1.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/mimic-fn
signal-exit@3.0.7 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/signal-exit
strip-final-newline@2.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/strip-final-newline
fastest-levenshtein@1.0.12 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/fastest-levenshtein
import-local@3.1.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/import-local
pkg-dir@4.2.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/pkg-dir
find-up@4.1.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/pkg-dir/node_modules/find-up
locate-path@5.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/pkg-dir/node_modules/locate-path
p-locate@4.1.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/pkg-dir/node_modules/p-locate
p-limit@2.3.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/pkg-dir/node_modules/p-limit
p-try@2.2.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/p-try
resolve-cwd@3.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/resolve-cwd
resolve-from@5.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/resolve-from
interpret@2.2.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/interpret
rechoir@0.7.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/rechoir
resolve@1.22.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/resolve
is-core-module@2.9.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/is-core-module
path-parse@1.0.7 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/path-parse
supports-preserve-symlinks-flag@1.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/supports-preserve-symlinks-flag
webpack-merge@5.8.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/webpack-merge
clone-deep@4.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/clone-deep
is-plain-object@2.0.4 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/is-plain-object
isobject@3.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/isobject
kind-of@6.0.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/kind-of
shallow-clone@3.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/shallow-clone
wildcard@2.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/wildcard
ts-loader@8.4.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/ts-loader
enhanced-resolve@4.5.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/ts-loader/node_modules/enhanced-resolve
memory-fs@0.5.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/memory-fs
errno@0.1.8 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/errno
prr@1.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/prr
readable-stream@2.3.7 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/memory-fs/node_modules/readable-stream
core-util-is@1.0.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/core-util-is
isarray@1.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/memory-fs/node_modules/isarray
process-nextick-args@2.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/process-nextick-args
safe-buffer@5.1.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/memory-fs/node_modules/safe-buffer
string_decoder@1.1.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/memory-fs/node_modules/string_decoder
util-deprecate@1.0.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/util-deprecate
tapable@1.1.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/ts-loader/node_modules/tapable
loader-utils@2.0.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/loader-utils
big.js@5.2.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/big.js
emojis-list@3.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/emojis-list
json5@2.2.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/json5
micromatch@4.0.5 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/micromatch
semver@7.3.7 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/ts-loader/node_modules/semver
lru-cache@6.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/lru-cache
yallist@4.0.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/yallist
fsevents@2.3.2 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/fsevents
isarray@0.0.1 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/isarray
memory-streams@0.1.3 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/memory-streams
readable-stream@1.0.34 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/readable-stream
string_decoder@0.10.31 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/string_decoder
vscode-debugadapter-testsupport@1.51.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/vscode-debugadapter-testsupport
vscode-debugprotocol@1.51.0 /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb/node_modules/vscode-debugprotocol
npm ERR! code ENOTCACHEDetchMetadata: sill install loadAllDepsIntoIdealTree loa
npm ERR! request to https://registry.npmjs.org/@vscode%2fdebugprotocol failed: cache mode is 'only-if-cached' but no cached response available.

npm ERR! A complete log of this run can be found in:
npm ERR!     /build/.npm/_logs/2022-06-09T21_12_56_579Z-debug.log

/build/.npm/_logs/2022-06-09T21_12_56_579Z-debug.log
0 info it worked if it ends with ok
1 verbose cli [
1 verbose cli   '/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node',
1 verbose cli   '/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/npm',
1 verbose cli   '--offline',
1 verbose cli   '--nodedir=/nix/store/v270rn7rggqgmraj70rllb18mva64gis-node-sources',
1 verbose cli   '--production',
1 verbose cli   'install'
1 verbose cli ]
2 info using npm@6.14.17
3 info using node@v14.19.3
4 verbose npm-session e22e2f45fa7a2ae7
5 silly install runPreinstallTopLevelLifecycles
6 silly preinstall vscode-lldb@1.7.0
7 info lifecycle vscode-lldb@1.7.0~preinstall: vscode-lldb@1.7.0
8 silly install loadCurrentTree
9 silly install readLocalPackageData
10 timing stage:loadCurrentTree Completed in 315ms
11 silly install loadIdealTree
12 silly install cloneCurrentTreeToIdealTree
13 timing stage:loadIdealTree:cloneCurrentTree Completed in 2ms
14 silly install loadShrinkwrap
15 timing stage:loadIdealTree:loadShrinkwrap Completed in 138ms
16 silly install loadAllDepsIntoIdealTree
17 silly fetchPackageMetaData error for @vscode/debugprotocol@^1.53.0 request to https://registry.npmjs.org/@vscode%2fdebugprotocol failed: cache mode is 'only-if-cached' but no cached response available.
18 silly fetchPackageMetaData error for @vscode/debugadapter-testsupport@^1.51.0 request to https://registry.npmjs.org/@vscode%2fdebugadapter-testsupport failed: cache mode is 'only-if-cached' but no cached response available.
19 silly fetchPackageMetaData error for @vscode/debugprotocol@^1.53.0 request to https://registry.npmjs.org/@vscode%2fdebugprotocol failed: cache mode is 'only-if-cached' but no cached response available.
20 silly fetchPackageMetaData error for @vscode/debugadapter-testsupport@^1.51.0 request to https://registry.npmjs.org/@vscode%2fdebugadapter-testsupport failed: cache mode is 'only-if-cached' but no cached response available.
21 timing stage:rollbackFailedOptional Completed in 1ms
22 timing stage:runTopLevelLifecycles Completed in 491ms
23 silly saveTree vscode-lldb@1.7.0
23 silly saveTree +-- @types/mocha@7.0.2
23 silly saveTree +-- @types/node@8.10.66
23 silly saveTree +-- @types/vscode@1.67.0
23 silly saveTree +-- @types/yauzl@2.10.0
23 silly saveTree +-- mocha@8.4.0
23 silly saveTree | +-- @ungap/promise-all-settled@1.1.2
23 silly saveTree | +-- ansi-colors@4.1.1
23 silly saveTree | +-- browser-stdout@1.3.1
23 silly saveTree | +-- chokidar@3.5.1
23 silly saveTree | | +-- anymatch@3.1.2
23 silly saveTree | | | +-- normalize-path@3.0.0
23 silly saveTree | | | `-- picomatch@2.3.1
23 silly saveTree | | +-- braces@3.0.2
23 silly saveTree | | | `-- fill-range@7.0.1
23 silly saveTree | | |   `-- to-regex-range@5.0.1
23 silly saveTree | | |     `-- is-number@7.0.0
23 silly saveTree | | +-- fsevents@2.3.2
23 silly saveTree | | +-- glob-parent@5.1.2
23 silly saveTree | | | `-- is-glob@4.0.3
23 silly saveTree | | |   `-- is-extglob@2.1.1
23 silly saveTree | | +-- is-binary-path@2.1.0
23 silly saveTree | | | `-- binary-extensions@2.2.0
23 silly saveTree | | +-- is-glob@4.0.3
23 silly saveTree | | +-- normalize-path@3.0.0
23 silly saveTree | | `-- readdirp@3.5.0
23 silly saveTree | +-- debug@4.3.1
23 silly saveTree | | `-- ms@2.1.2
23 silly saveTree | +-- diff@5.0.0
23 silly saveTree | +-- escape-string-regexp@4.0.0
23 silly saveTree | +-- find-up@5.0.0
23 silly saveTree | | +-- locate-path@6.0.0
23 silly saveTree | | | `-- p-locate@5.0.0
23 silly saveTree | | |   `-- p-limit@3.1.0
23 silly saveTree | | |     `-- yocto-queue@0.1.0
23 silly saveTree | | `-- path-exists@4.0.0
23 silly saveTree | +-- glob@7.1.6
23 silly saveTree | | +-- fs.realpath@1.0.0
23 silly saveTree | | +-- inflight@1.0.6
23 silly saveTree | | | +-- once@1.4.0
23 silly saveTree | | | | `-- wrappy@1.0.2
23 silly saveTree | | | `-- wrappy@1.0.2
23 silly saveTree | | +-- inherits@2.0.4
23 silly saveTree | | +-- minimatch@3.0.4
23 silly saveTree | | | `-- brace-expansion@1.1.11
23 silly saveTree | | |   +-- balanced-match@1.0.2
23 silly saveTree | | |   `-- concat-map@0.0.1
23 silly saveTree | | +-- once@1.4.0
23 silly saveTree | | `-- path-is-absolute@1.0.1
23 silly saveTree | +-- growl@1.10.5
23 silly saveTree | +-- he@1.2.0
23 silly saveTree | +-- js-yaml@4.0.0
23 silly saveTree | | `-- argparse@2.0.1
23 silly saveTree | +-- log-symbols@4.0.0
23 silly saveTree | | `-- chalk@4.1.2
23 silly saveTree | |   +-- ansi-styles@4.3.0
23 silly saveTree | |   | `-- color-convert@2.0.1
23 silly saveTree | |   |   `-- color-name@1.1.4
23 silly saveTree | |   `-- supports-color@7.2.0
23 silly saveTree | |     `-- has-flag@4.0.0
23 silly saveTree | +-- minimatch@3.0.4
23 silly saveTree | +-- ms@2.1.3
23 silly saveTree | +-- nanoid@3.1.20
23 silly saveTree | +-- serialize-javascript@5.0.1
23 silly saveTree | | `-- randombytes@2.1.0
23 silly saveTree | |   `-- safe-buffer@5.2.1
23 silly saveTree | +-- strip-json-comments@3.1.1
23 silly saveTree | +-- supports-color@8.1.1
23 silly saveTree | +-- which@2.0.2
23 silly saveTree | | `-- isexe@2.0.0
23 silly saveTree | +-- wide-align@1.1.3
23 silly saveTree | | `-- string-width@2.1.1
23 silly saveTree | |   +-- is-fullwidth-code-point@2.0.0
23 silly saveTree | |   `-- strip-ansi@4.0.0
23 silly saveTree | |     `-- ansi-regex@3.0.1
23 silly saveTree | +-- workerpool@6.1.0
23 silly saveTree | +-- yargs-parser@20.2.4
23 silly saveTree | +-- yargs-unparser@2.0.0
23 silly saveTree | | +-- camelcase@6.3.0
23 silly saveTree | | +-- decamelize@4.0.0
23 silly saveTree | | +-- flat@5.0.2
23 silly saveTree | | `-- is-plain-obj@2.1.0
23 silly saveTree | `-- yargs@16.2.0
23 silly saveTree |   +-- cliui@7.0.4
23 silly saveTree |   | +-- string-width@4.2.3
23 silly saveTree |   | | +-- emoji-regex@8.0.0
23 silly saveTree |   | | +-- is-fullwidth-code-point@3.0.0
23 silly saveTree |   | | `-- strip-ansi@6.0.1
23 silly saveTree |   | |   `-- ansi-regex@5.0.1
23 silly saveTree |   | +-- strip-ansi@6.0.1
23 silly saveTree |   | `-- wrap-ansi@7.0.0
23 silly saveTree |   |   +-- string-width@4.2.3
23 silly saveTree |   |   | +-- is-fullwidth-code-point@3.0.0
23 silly saveTree |   |   | `-- strip-ansi@6.0.1
23 silly saveTree |   |   |   `-- ansi-regex@5.0.1
23 silly saveTree |   |   `-- strip-ansi@6.0.1
23 silly saveTree |   +-- escalade@3.1.1
23 silly saveTree |   +-- get-caller-file@2.0.5
23 silly saveTree |   +-- require-directory@2.1.1
23 silly saveTree |   +-- string-width@4.2.3
23 silly saveTree |   | +-- is-fullwidth-code-point@3.0.0
23 silly saveTree |   | `-- strip-ansi@6.0.1
23 silly saveTree |   |   `-- ansi-regex@5.0.1
23 silly saveTree |   `-- y18n@5.0.8
23 silly saveTree +-- source-map-support@0.5.21
23 silly saveTree | +-- buffer-from@1.1.2
23 silly saveTree | `-- source-map@0.6.1
23 silly saveTree +-- string-argv@0.3.1
23 silly saveTree +-- ts-loader@8.4.0
23 silly saveTree | +-- enhanced-resolve@4.5.0
23 silly saveTree | | +-- graceful-fs@4.2.10
23 silly saveTree | | +-- memory-fs@0.5.0
23 silly saveTree | | | +-- errno@0.1.8
23 silly saveTree | | | | `-- prr@1.0.1
23 silly saveTree | | | `-- readable-stream@2.3.7
23 silly saveTree | | |   +-- core-util-is@1.0.3
23 silly saveTree | | |   +-- isarray@1.0.0
23 silly saveTree | | |   +-- process-nextick-args@2.0.1
23 silly saveTree | | |   +-- safe-buffer@5.1.2
23 silly saveTree | | |   +-- string_decoder@1.1.1
23 silly saveTree | | |   `-- util-deprecate@1.0.2
23 silly saveTree | | `-- tapable@1.1.3
23 silly saveTree | +-- loader-utils@2.0.2
23 silly saveTree | | +-- big.js@5.2.2
23 silly saveTree | | +-- emojis-list@3.0.0
23 silly saveTree | | `-- json5@2.2.1
23 silly saveTree | +-- micromatch@4.0.5
23 silly saveTree | `-- semver@7.3.7
23 silly saveTree |   `-- lru-cache@6.0.0
23 silly saveTree |     `-- yallist@4.0.0
23 silly saveTree +-- typescript@4.7.3
23 silly saveTree +-- vsce@1.88.0
23 silly saveTree | +-- azure-devops-node-api@10.2.2
23 silly saveTree | | +-- tunnel@0.0.6
23 silly saveTree | | `-- typed-rest-client@1.8.9
23 silly saveTree | |   +-- qs@6.10.5
23 silly saveTree | |   | `-- side-channel@1.0.4
23 silly saveTree | |   |   +-- call-bind@1.0.2
23 silly saveTree | |   |   | +-- function-bind@1.1.1
23 silly saveTree | |   |   | `-- get-intrinsic@1.1.1
23 silly saveTree | |   |   |   +-- has-symbols@1.0.3
23 silly saveTree | |   |   |   `-- has@1.0.3
23 silly saveTree | |   |   +-- get-intrinsic@1.1.1
23 silly saveTree | |   |   `-- object-inspect@1.12.2
23 silly saveTree | |   `-- underscore@1.13.4
23 silly saveTree | +-- chalk@2.4.2
23 silly saveTree | | +-- ansi-styles@3.2.1
23 silly saveTree | | | `-- color-convert@1.9.3
23 silly saveTree | | |   `-- color-name@1.1.3
23 silly saveTree | | +-- escape-string-regexp@1.0.5
23 silly saveTree | | `-- supports-color@5.5.0
23 silly saveTree | |   `-- has-flag@3.0.0
23 silly saveTree | +-- cheerio@1.0.0-rc.11
23 silly saveTree | | +-- cheerio-select@2.1.0
23 silly saveTree | | | +-- boolbase@1.0.0
23 silly saveTree | | | +-- css-select@5.1.0
23 silly saveTree | | | | +-- css-what@6.1.0
23 silly saveTree | | | | +-- domhandler@5.0.3
23 silly saveTree | | | | | `-- domelementtype@2.3.0
23 silly saveTree | | | | +-- domutils@3.0.1
23 silly saveTree | | | | | `-- dom-serializer@2.0.0
23 silly saveTree | | | | |   `-- entities@4.3.0
23 silly saveTree | | | | `-- nth-check@2.1.1
23 silly saveTree | | | +-- css-what@6.1.0
23 silly saveTree | | | +-- domelementtype@2.3.0
23 silly saveTree | | | +-- domhandler@5.0.3
23 silly saveTree | | | `-- domutils@3.0.1
23 silly saveTree | | +-- dom-serializer@2.0.0
23 silly saveTree | | +-- domhandler@5.0.3
23 silly saveTree | | +-- domutils@3.0.1
23 silly saveTree | | +-- htmlparser2@8.0.1
23 silly saveTree | | +-- parse5-htmlparser2-tree-adapter@7.0.0
23 silly saveTree | | | `-- parse5@7.0.0
23 silly saveTree | | +-- parse5@7.0.0
23 silly saveTree | | `-- tslib@2.4.0
23 silly saveTree | +-- commander@6.2.1
23 silly saveTree | +-- denodeify@1.2.1
23 silly saveTree | +-- leven@3.1.0
23 silly saveTree | +-- lodash@4.17.21
23 silly saveTree | +-- markdown-it@10.0.0
23 silly saveTree | | +-- argparse@1.0.10
23 silly saveTree | | | `-- sprintf-js@1.0.3
23 silly saveTree | | +-- entities@2.0.3
23 silly saveTree | | +-- linkify-it@2.2.0
23 silly saveTree | | | `-- uc.micro@1.0.6
23 silly saveTree | | +-- mdurl@1.0.1
23 silly saveTree | | `-- uc.micro@1.0.6
23 silly saveTree | +-- mime@1.6.0
23 silly saveTree | +-- osenv@0.1.5
23 silly saveTree | | +-- os-homedir@1.0.2
23 silly saveTree | | `-- os-tmpdir@1.0.2
23 silly saveTree | +-- parse-semver@1.1.1
23 silly saveTree | | `-- semver@5.7.1
23 silly saveTree | +-- read@1.0.7
23 silly saveTree | | `-- mute-stream@0.0.8
23 silly saveTree | +-- semver@5.7.1
23 silly saveTree | +-- tmp@0.0.29
23 silly saveTree | +-- typed-rest-client@1.8.9
23 silly saveTree | +-- url-join@1.1.0
23 silly saveTree | +-- yauzl@2.10.0
23 silly saveTree | | +-- buffer-crc32@0.2.13
23 silly saveTree | | `-- fd-slicer@1.1.0
23 silly saveTree | |   `-- pend@1.2.0
23 silly saveTree | `-- yazl@2.5.1
23 silly saveTree +-- webpack-cli@4.9.2
23 silly saveTree | +-- @discoveryjs/json-ext@0.5.7
23 silly saveTree | +-- @webpack-cli/configtest@1.1.1
23 silly saveTree | +-- @webpack-cli/info@1.4.1
23 silly saveTree | | `-- envinfo@7.8.1
23 silly saveTree | +-- @webpack-cli/serve@1.6.1
23 silly saveTree | +-- colorette@2.0.17
23 silly saveTree | +-- commander@7.2.0
23 silly saveTree | +-- execa@5.1.1
23 silly saveTree | | +-- cross-spawn@7.0.3
23 silly saveTree | | | +-- path-key@3.1.1
23 silly saveTree | | | `-- shebang-command@2.0.0
23 silly saveTree | | |   `-- shebang-regex@3.0.0
23 silly saveTree | | +-- get-stream@6.0.1
23 silly saveTree | | +-- human-signals@2.1.0
23 silly saveTree | | +-- is-stream@2.0.1
23 silly saveTree | | +-- merge-stream@2.0.0
23 silly saveTree | | +-- npm-run-path@4.0.1
23 silly saveTree | | +-- onetime@5.1.2
23 silly saveTree | | | `-- mimic-fn@2.1.0
23 silly saveTree | | +-- signal-exit@3.0.7
23 silly saveTree | | `-- strip-final-newline@2.0.0
23 silly saveTree | +-- fastest-levenshtein@1.0.12
23 silly saveTree | +-- import-local@3.1.0
23 silly saveTree | | +-- pkg-dir@4.2.0
23 silly saveTree | | | `-- find-up@4.1.0
23 silly saveTree | | |   `-- locate-path@5.0.0
23 silly saveTree | | |     `-- p-locate@4.1.0
23 silly saveTree | | |       `-- p-limit@2.3.0
23 silly saveTree | | |         `-- p-try@2.2.0
23 silly saveTree | | `-- resolve-cwd@3.0.0
23 silly saveTree | |   `-- resolve-from@5.0.0
23 silly saveTree | +-- interpret@2.2.0
23 silly saveTree | +-- rechoir@0.7.1
23 silly saveTree | | `-- resolve@1.22.0
23 silly saveTree | |   +-- is-core-module@2.9.0
23 silly saveTree | |   +-- path-parse@1.0.7
23 silly saveTree | |   `-- supports-preserve-symlinks-flag@1.0.0
23 silly saveTree | `-- webpack-merge@5.8.0
23 silly saveTree |   +-- clone-deep@4.0.1
23 silly saveTree |   | +-- is-plain-object@2.0.4
23 silly saveTree |   | | `-- isobject@3.0.1
23 silly saveTree |   | +-- kind-of@6.0.3
23 silly saveTree |   | `-- shallow-clone@3.0.1
23 silly saveTree |   `-- wildcard@2.0.0
23 silly saveTree +-- webpack@5.73.0
23 silly saveTree | +-- @types/eslint-scope@3.7.3
23 silly saveTree | | +-- @types/eslint@8.4.2
23 silly saveTree | | | +-- @types/estree@0.0.51
23 silly saveTree | | | `-- @types/json-schema@7.0.11
23 silly saveTree | | `-- @types/estree@0.0.51
23 silly saveTree | +-- @types/estree@0.0.51
23 silly saveTree | +-- @webassemblyjs/ast@1.11.1
23 silly saveTree | | +-- @webassemblyjs/helper-numbers@1.11.1
23 silly saveTree | | | +-- @webassemblyjs/floating-point-hex-parser@1.11.1
23 silly saveTree | | | +-- @webassemblyjs/helper-api-error@1.11.1
23 silly saveTree | | | `-- @xtuc/long@4.2.2
23 silly saveTree | | `-- @webassemblyjs/helper-wasm-bytecode@1.11.1
23 silly saveTree | +-- @webassemblyjs/wasm-edit@1.11.1
23 silly saveTree | | +-- @webassemblyjs/helper-buffer@1.11.1
23 silly saveTree | | +-- @webassemblyjs/helper-wasm-section@1.11.1
23 silly saveTree | | | `-- @webassemblyjs/wasm-gen@1.11.1
23 silly saveTree | | |   +-- @webassemblyjs/ieee754@1.11.1
23 silly saveTree | | |   | `-- @xtuc/ieee754@1.2.0
23 silly saveTree | | |   +-- @webassemblyjs/leb128@1.11.1
23 silly saveTree | | |   `-- @webassemblyjs/utf8@1.11.1
23 silly saveTree | | +-- @webassemblyjs/wasm-gen@1.11.1
23 silly saveTree | | +-- @webassemblyjs/wasm-opt@1.11.1
23 silly saveTree | | | `-- @webassemblyjs/wasm-parser@1.11.1
23 silly saveTree | | +-- @webassemblyjs/wasm-parser@1.11.1
23 silly saveTree | | `-- @webassemblyjs/wast-printer@1.11.1
23 silly saveTree | +-- @webassemblyjs/wasm-parser@1.11.1
23 silly saveTree | +-- acorn-import-assertions@1.8.0
23 silly saveTree | +-- acorn@8.7.1
23 silly saveTree | +-- browserslist@4.20.4
23 silly saveTree | | +-- caniuse-lite@1.0.30001349
23 silly saveTree | | +-- electron-to-chromium@1.4.147
23 silly saveTree | | +-- node-releases@2.0.5
23 silly saveTree | | `-- picocolors@1.0.0
23 silly saveTree | +-- chrome-trace-event@1.0.3
23 silly saveTree | +-- enhanced-resolve@5.9.3
23 silly saveTree | | `-- tapable@2.2.1
23 silly saveTree | +-- es-module-lexer@0.9.3
23 silly saveTree | +-- eslint-scope@5.1.1
23 silly saveTree | | +-- esrecurse@4.3.0
23 silly saveTree | | | `-- estraverse@5.3.0
23 silly saveTree | | `-- estraverse@4.3.0
23 silly saveTree | +-- events@3.3.0
23 silly saveTree | +-- glob-to-regexp@0.4.1
23 silly saveTree | +-- json-parse-even-better-errors@2.3.1
23 silly saveTree | +-- loader-runner@4.3.0
23 silly saveTree | +-- mime-types@2.1.35
23 silly saveTree | | `-- mime-db@1.52.0
23 silly saveTree | +-- neo-async@2.6.2
23 silly saveTree | +-- schema-utils@3.1.1
23 silly saveTree | | +-- ajv-keywords@3.5.2
23 silly saveTree | | `-- ajv@6.12.6
23 silly saveTree | |   +-- fast-deep-equal@3.1.3
23 silly saveTree | |   +-- fast-json-stable-stringify@2.1.0
23 silly saveTree | |   +-- json-schema-traverse@0.4.1
23 silly saveTree | |   `-- uri-js@4.4.1
23 silly saveTree | |     `-- punycode@2.1.1
23 silly saveTree | +-- tapable@2.2.1
23 silly saveTree | +-- terser-webpack-plugin@5.3.3
23 silly saveTree | | +-- @jridgewell/trace-mapping@0.3.13
23 silly saveTree | | | +-- @jridgewell/resolve-uri@3.0.7
23 silly saveTree | | | `-- @jridgewell/sourcemap-codec@1.4.13
23 silly saveTree | | +-- jest-worker@27.5.1
23 silly saveTree | | +-- serialize-javascript@6.0.0
23 silly saveTree | | `-- terser@5.14.0
23 silly saveTree | |   +-- @jridgewell/source-map@0.3.2
23 silly saveTree | |   | `-- @jridgewell/gen-mapping@0.3.1
23 silly saveTree | |   |   `-- @jridgewell/set-array@1.1.1
23 silly saveTree | |   `-- commander@2.20.3
23 silly saveTree | +-- watchpack@2.4.0
23 silly saveTree | `-- webpack-sources@3.2.3
23 silly saveTree +-- yaml@1.10.2
23 silly saveTree `-- yauzl@2.10.0
24 verbose stack Error: request to https://registry.npmjs.org/@vscode%2fdebugprotocol failed: cache mode is 'only-if-cached' but no cached response available.
24 verbose stack     at /nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/lib/node_modules/npm/node_modules/make-fetch-happen/index.js:166:21
24 verbose stack     at tryCatcher (/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/lib/node_modules/npm/node_modules/bluebird/js/release/util.js:16:23)
24 verbose stack     at Promise._settlePromiseFromHandler (/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/lib/node_modules/npm/node_modules/bluebird/js/release/promise.js:517:31)
24 verbose stack     at Promise._settlePromise (/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/lib/node_modules/npm/node_modules/bluebird/js/release/promise.js:574:18)
24 verbose stack     at Promise._settlePromise0 (/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/lib/node_modules/npm/node_modules/bluebird/js/release/promise.js:619:10)
24 verbose stack     at Promise._settlePromises (/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/lib/node_modules/npm/node_modules/bluebird/js/release/promise.js:699:18)
24 verbose stack     at Promise._fulfill (/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/lib/node_modules/npm/node_modules/bluebird/js/release/promise.js:643:18)
24 verbose stack     at Promise._resolveCallback (/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/lib/node_modules/npm/node_modules/bluebird/js/release/promise.js:437:57)
24 verbose stack     at Promise._settlePromiseFromHandler (/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/lib/node_modules/npm/node_modules/bluebird/js/release/promise.js:529:17)
24 verbose stack     at Promise._settlePromise (/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/lib/node_modules/npm/node_modules/bluebird/js/release/promise.js:574:18)
24 verbose stack     at Promise._settlePromise0 (/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/lib/node_modules/npm/node_modules/bluebird/js/release/promise.js:619:10)
24 verbose stack     at Promise._settlePromises (/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/lib/node_modules/npm/node_modules/bluebird/js/release/promise.js:699:18)
24 verbose stack     at Promise._fulfill (/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/lib/node_modules/npm/node_modules/bluebird/js/release/promise.js:643:18)
24 verbose stack     at Promise._resolveCallback (/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/lib/node_modules/npm/node_modules/bluebird/js/release/promise.js:437:57)
24 verbose stack     at Promise._settlePromiseFromHandler (/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/lib/node_modules/npm/node_modules/bluebird/js/release/promise.js:529:17)
24 verbose stack     at Promise._settlePromise (/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/lib/node_modules/npm/node_modules/bluebird/js/release/promise.js:574:18)
25 verbose cwd /nix/store/fbh6hz76zfm0q04l66051y2ask40w5zv-vscode-lldb-1.7.0/lib/node_modules/vscode-lldb
26 verbose Linux 5.15.39
27 verbose argv "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/node" "/nix/store/liq2m5v995wh5kzbvw9il4p4iwniwsjq-nodejs-14.19.3/bin/npm" "--offline" "--nodedir=/nix/store/v270rn7rggqgmraj70rllb18mva64gis-node-sources" "--production" "install"
28 verbose node v14.19.3
29 verbose npm  v6.14.17
30 error code ENOTCACHED
31 error request to https://registry.npmjs.org/@vscode%2fdebugprotocol failed: cache mode is 'only-if-cached' but no cached response available.
32 verbose exit [ 1, true ]

In particular the error ENOTCACHED seems come up with a few issues in [node2nix](https://github.com/svanderburg/node2nix/issues?q=is%3Aissue+is%3Aopen+ENOTCACHED) and in other projects. I tried building with different versions of nodejs but encountered other issues.
