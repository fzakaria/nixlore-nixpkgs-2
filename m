From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-08-11
Date: Sat, 12 Aug 2023 18:35:15 +0000
Message-ID: <248496.c1676046968@nixpkgs.nixlore.dev>
In-Reply-To: <248496@nixpkgs.nixlore.dev>
References: <248496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248496#issuecomment-1676046968
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the related error:

```
error: builder for '/nix/store/y1a6anshdi0y81nwbrwqb5r5y2psdd0l-basement-0.0.16.drv' failed with exit code 1;
       last 10 log lines:
       >
       > Basement/Numerical/Conversion.hs:29:1: error:
       >     Could not find module ‘GHC.IntWord64’
       >     Use -v (or `:set -v` in ghci) to see a list of the files searched for.
       >    |
       > 29 | import GHC.IntWord64
       >    | ^^^^^^^^^^^^^^^^^^^^
       > [20 of 84] Compiling Basement.Numerical.Number ( Basement/Numerical/Number.hs, dist/build/Basement/Numerical/Number.o, dist/build/Basement/Numerical/Number.dyn_o )
       > [22 of 84] Compiling Basement.Types.Char7 ( Basement/Types/Char7.hs, dist/build/Basement/Types/Char7.o, dist/build/Basement/Types/Char7.dyn_o )
       > [23 of 84] Compiling Basement.Base16  ( Basement/Base16.hs, dist/build/Basement/Base16.o, dist/build/Basement/Base16.dyn_o )
       For full logs, run 'nix log /nix/store/y1a6anshdi0y81nwbrwqb5r5y2psdd0l-basement-0.0.16.drv'.
error: 1 dependencies of derivation '/nix/store/wkp4wvw0v7i6p2x2vj138czv2882c2zn-foundation-0.0.30.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rv3iz1s15lb4m6yf01zx46x5qi60bzas-socks-0.6.1.drv' failed to build
error: 2 dependencies of derivation '/nix/store/ylyd8i6jx4x7ywgfkyv3xm4vjk3y3bm8-memory-0.17.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y0v5xxa8802v0m9rczhh03prpwqhwwjw-asn1-types-0.3.4.drv' failed to build
error: 2 dependencies of derivation '/nix/store/dxxmm34jsm9v8lfd403xdakl95idnvdq-cryptonite-0.30.drv' failed to build
error: 2 dependencies of derivation '/nix/store/j8jr5bf7k9pqajshaknld0qyvl0f334w-pem-0.2.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h6izca3d5g8a9rhj4mlzmkbz91zy5h8v-asn1-encoding-0.9.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b6a3fcln14v7cbqxgzkdlc1lxw7sdfdx-http2-3.0.3.drv' failed to build
error: 2 dependencies of derivation '/nix/store/3q6pdacjq5ww33r549p45szfsbh3x6lb-asn1-parse-0.9.5.drv' failed to build
error: 6 dependencies of derivation '/nix/store/4zdmwjp2whf41kyyxrmdh3c7q25k871c-x509-1.7.7.drv' failed to build
error: 2 dependencies of derivation '/nix/store/rjn1ibzmb34v71i7zp9ff3w0nna099xn-warp-3.3.23.drv' failed to build
error: 5 dependencies of derivation '/nix/store/x8ihl783x2ln77kka4bwvi2zczx910i9-x509-store-1.6.9.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c5yp3wpzqjg0n3g3arcsy77n3xkchaqk-wai-extra-3.1.13.0.drv' failed to build
error: 3 dependencies of derivation '/nix/store/aj13ay776l4wrfgkrfzaqxy6rqhd3pld-x509-system-1.6.7.drv' failed to build
error: 7 dependencies of derivation '/nix/store/wfx5l7ag58v7c5z11729cin1wba64c0f-x509-validation-1.6.12.drv' failed to build
error: 1 dependencies of derivation '/nix/store/va1ilj5ja7f05rxdflf0f67zm51ydbf0-hspec-wai-0.11.1.drv' failed to build
error: 7 dependencies of derivation '/nix/store/36sajpc66ckcxld5lnjfgygkrgk73r35-tls-1.5.8.drv' failed to build
error: 4 dependencies of derivation '/nix/store/p2g82ykyf19sv0ny3wxykkw35ki6xfid-wai-app-static-3.1.7.4.drv' failed to build
error: 7 dependencies of derivation '/nix/store/jmfbq7x623jr9mk4w4diacl5qfry403p-connection-0.3.1.drv' failed to build
error: 4 dependencies of derivation '/nix/store/66p8gm5i3jv6gl9n1wr6rgbpk83ibd5l-servant-server-0.19.2.drv' failed to build
error: 4 dependencies of derivation '/nix/store/ib0gb782sdwgn3175l1fnysqvkam1iwh-http-client-tls-0.3.6.1.drv' failed to build
error: 5 dependencies of derivation '/nix/store/nv35kwkqnnff11pd9a6zgzs164cvhqyk-pandoc-2.19.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vhds2xmidg4kpi4cwiczal7gkap1n43w-gssdp-1.6.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cqwn1w8v8ywzq74bs8k6kycc7605fhn0-gupnp-1.6.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9r67yzfn8mkk4l39n2zaxzlvpy63cv9f-gupnp-igd-1.6.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3f13xl9qnm4lrf3szw5j6xk72xgl8bzv-libnice-0.1.21.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f760zrj30y8l4s1wgi42jqsgpqr71lzx-gst-plugins-bad-1.22.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wylnp8dpg4najmv9yabqrf5xbb8s844s-nvidia-vaapi-driver-0.0.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5m2flcllf2pzibfgnmgyz75gqd9a8yc5-opengl-drivers-32bit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8d71vyy40yky12qdvn2g6mnycaxy7nj8-steam-run-usr-multi.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pfrcsp0fnxi83cppbxzlfsgrcjyh170h-steam-usr-multi.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vind0y1x203xn71q4zhzz7n896rpg4sj-nixos-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kh2wbab981bqr2pj8rn9720v2k30hi7l-steam-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9lknz8h7cys7xnyzqcldm8rbhw5ikxwy-steam-run-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l1fxh2ajypw10ha6b6zpkw4h8czzpcgy-steam-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gc0hhkq4iw71pf3kylv6mps1zjibf2q9-steam-run-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6n2xnzc7jg70w5f04vsg32j4gv24ws6x-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b4j4kb3qc9r0gb153syhzx42ni5qs69a-steam-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fhdr1qnrjbb0110ld2aabgnsz82a6jqf-steam.drv' failed to build
```
