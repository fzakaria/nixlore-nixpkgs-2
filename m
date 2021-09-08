From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_4: 4.1.0 -> 4.2.1
Date: Wed, 08 Sep 2021 18:34:21 +0000
Message-ID: <136004.c915475286@nixpkgs.nixlore.dev>
In-Reply-To: <136004@nixpkgs.nixlore.dev>
References: <136004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136004#issuecomment-915475286
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.1.0 fails build on m1 darwin hydra
https://hydra.nixos.org/build/152240577/nixlog/8
```
ERROR: /private/tmp/nix-build-bazel-4.1.0.drv-0/bazel_kwMjBOrB/out/external/com_google_protobuf/BUILD:377:11: Linking external/com_google_protobuf/libprotoc_lib.a failed: (Exit 1): ar failed: error executing command 
  (cd /private/tmp/nix-build-bazel-4.1.0.drv-0/bazel_kwMjBOrB/out/execroot/io_bazel && \
  exec env - \
    PATH=/nix/store/9k3gs858f4q9vj328nkpfhydps34mhmx-zip-3.0/bin:/nix/store/bvsn3pwjpajrdf104zgxbf937wqpzwbr-python3-3.9.6/bin:/nix/store/0lz6q8yk7i151pkdqb9zdr2mrhkda3ql-unzip-6.0/bin:/nix/store/s2v06b2m3w9816zrppwpiddfysc370ii-which-2.21/bin:/nix/store/bwr2q22ybdjl31yi9mza8r9nzl5cl5nb-bash/bin:/nix/store/67ik3kdijgfk32g3438998z7v7z0y022-cctools-port-949.0.1/bin:/nix/store/s3inv443kpy2ghc0y9k9fkhzjillmqx1-clang-wrapper-11.1.0/bin:/nix/store/2n9xp491kavknz6dp0p6rk3czrwb74i9-clang-11.1.0/bin:/nix/store/3z3l1w9bqdd2slzfawcsqx1n3hzdia1i-coreutils-8.32/bin:/nix/store/7m7sqncxxm86qici5sya6wqbxvl8pl7w-cctools-binutils-darwin-wrapper-949.0.1/bin:/nix/store/famk49fc6hy95rb1ig0v67r3qni0f8gg-cctools-binutils-darwin-949.0.1/bin:/nix/store/23v76wa3fh6yl2nhbd350i7xsh0vmk2f-zulu11.48.21-ca-jdk-11.0.11/bin:/nix/store/3z3l1w9bqdd2slzfawcsqx1n3hzdia1i-coreutils-8.32/bin:/nix/store/pfxv6ikyz2fp1g2dlrk2zihckiyf12z7-findutils-4.8.0/bin:/nix/store/yhwc5gpzma8iv31spmn7wvgynaizvxcb-diffutils-3.7/bin:/nix/store/4vidrnjh9750fpfyby8rysb9dgxx1p8j-gnused-4.8/bin:/nix/store/5wjgbkcv93awdg9g7p1brc85ygi463rk-gnugrep-3.6/bin:/nix/store/7lsh119f052zpiidfdcpim5r9fi7h9l1-gawk-5.1.0/bin:/nix/store/mh1rcjgl181jk52id13b9wzm71wlj8h3-gnutar-1.34/bin:/nix/store/jbb0gf03cpp5h3wayqp0f84hb4a3h5q3-gzip-1.10/bin:/nix/store/fm3irf9iiymd7nxn6h9pnjgrgcaf7qjd-bzip2-1.0.6.0.2-bin/bin:/nix/store/5yl01h6vbra4kr24qnz24kl217r8dy42-gnumake-4.3/bin:/nix/store/rz3zq8dw9srfs4kv4plwry50chsxidq0-bash-4.4-p23/bin:/nix/store/chk4f0f5n2cadzdw6prwcpjkk2xda0aq-patch-2.7.6/bin:/nix/store/8mky34c1fnx5wbf6sfzdw2z5rbm8gp3k-xz-5.2.5-bin/bin:/nix/store/rz3zq8dw9srfs4kv4plwry50chsxidq0-bash-4.4-p23/bin:/nix/store/3z3l1w9bqdd2slzfawcsqx1n3hzdia1i-coreutils-8.32/bin:/nix/store/pfxv6ikyz2fp1g2dlrk2zihckiyf12z7-findutils-4.8.0/bin:/nix/store/7lsh119f052zpiidfdcpim5r9fi7h9l1-gawk-5.1.0/bin:/nix/store/5wjgbkcv93awdg9g7p1brc85ygi463rk-gnugrep-3.6/bin:/nix/store/0w23dxjq3ihy13yyv3vf0yq5cdc0qq3d-gnutar-1.34/bin:/nix/store/4vidrnjh9750fpfyby8rysb9dgxx1p8j-gnused-4.8/bin:/nix/store/jbb0gf03cpp5h3wayqp0f84hb4a3h5q3-gzip-1.10/bin:/nix/store/s2v06b2m3w9816zrppwpiddfysc370ii-which-2.21/bin:/nix/store/0lz6q8yk7i151pkdqb9zdr2mrhkda3ql-unzip-6.0/bin:/nix/store/w1jm2iawkxwi301gkp58zm9v6c9b78yk-file-5.40/bin:/nix/store/9k3gs858f4q9vj328nkpfhydps34mhmx-zip-3.0/bin:/nix/store/s66brsrfcajp0m8yhpfrmk2c2q4h8b7p-python-2.7.18/bin:/nix/store/bvsn3pwjpajrdf104zgxbf937wqpzwbr-python3-3.9.6/bin \
    PWD=/proc/self/cwd \
  /nix/store/67ik3kdijgfk32g3438998z7v7z0y022-cctools-port-949.0.1/bin/ar @bazel-out/darwin_arm64-opt-exec-EDC14992/bin/external/com_google_protobuf/libprotoc_lib.a-2.params)
Execution platform: //:default_host_platform
[102 / 169] 7 actions running
    Compiling src/google/protobuf/descriptor.cc; 1s local
    Compiling src/google/protobuf/util/message_differencer.cc; 0s local
    Compiling src/google/protobuf/duration.pb.cc; 0s local
    Compiling src/google/protobuf/util/internal/utility.cc; 0s local
    Compiling src/google/protobuf/util/time_util.cc; 0s local
    @com_google_protobuf//:protobuf; 0s local
    @com_google_protobuf//:protobuf; 0s local
usage:  ar -d [-TLsv] archive file ...
        ar -m [-TLsv] archive file ...
```
