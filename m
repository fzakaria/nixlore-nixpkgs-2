From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cli-helpers: 2.15.1 -> 2.15.7
Date: Sun, 25 Oct 2026 15:23:23 +0000
Message-ID: <522156.c6399467146@nixpkgs.nixlore.dev>
In-Reply-To: <522156@nixpkgs.nixlore.dev>
References: <522156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522156#issuecomment-6399467146
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025152323.BHt-t1nd0_tUDbNdBP61hVh7yayhE6Lu4iupzHsv-r4@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 522156`
Commit: [`f82bc7efff1b5c9c4e66f4981b8ef86a6b16ff05`](https://github.com/NixOS/nixpkgs/commit/f82bc7efff1b5c9c4e66f4981b8ef86a6b16ff05) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f82bc7efff1b5c9c4e66f4981b8ef86a6b16ff05..pull/522156/head))
Merge: [`f171c2f73216868792b71cd4df2fb137163d73e9`](https://github.com/NixOS/nixpkgs/commit/f171c2f73216868792b71cd4df2fb137163d73e9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40203306118/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/02mqnhzy8ax784q5zn8xdw9cr0p33xxw-python3.14-litecli-1.17.1-dist \
  /nix/store/hikblfwmrlls0mkmya6ripvrdhyiha9h-mycli-2.20.0-dist \
  /nix/store/zj506n0lnlg00jaxnzn12v38p1jcy772-python3.14-pgcli-4.7.1-dist \
  /nix/store/yw3zkwvlqi3zw4p1k8qxnsgp4yik402r-python3.13-pgcli-4.7.1-dist \
  /nix/store/jk6z4ncdxi61x35vrlazxlzx63ffb208-python3.14-cli-helpers-2.15.2 \
  /nix/store/nys06fc0vx2ilg69qdpd7qil6gi7nirz-litecli-1.17.1-dist \
  /nix/store/m8nwdf65za3ha1yrqh9h9s7173c1crvz-litecli-1.17.1 \
  /nix/store/k8bzl2lfhvrcaflxxmsa2x35x9ni3g7l-python3.13-pgcli-4.7.1 \
  /nix/store/xq9a96333nrqq1finnqaf854ng5xi71k-python3.14-rdbms-connect-1.0.7-dist \
  /nix/store/vnj7a05cs8hjkjlnw1k6b7f8dyfyccwb-python3.14-pgcli-4.7.1-dist \
  /nix/store/3idnhavrahidqmwi6gh9mkf1rwaxlnz2-databricks-sql-cli-0.3.3-dist \
  /nix/store/sa3mfchpx8lsps4cp0k3mb58r9kklpm0-python3.14-litecli-1.17.1 \
  /nix/store/pqkgpni1gh8qnaax9yp79zkws1n5gacx-python3.14-rdbms-connect-1.0.7 \
  /nix/store/fa7dcf5y2m253psqkgx4flh72q1j8dbi-python3.14-pgcli-4.7.1 \
  /nix/store/83rgy57ypldg4pcadx78av1062lqn90g-python3.13-litecli-1.17.1 \
  /nix/store/nwdn68gy49hpna8y28vgm3i8l8pfmf1p-python3.13-litecli-1.17.1-dist \
  /nix/store/npb1ir75cr9wi84pdfdn7xhysz338s8h-python3.14-pgcli-4.7.1 \
  /nix/store/rl1vslapcl1kpl0kwn3pzp84ljw0gc8k-python3.13-cli-helpers-2.15.2-dist \
  /nix/store/hxlyzpcznc6ssvhi1dxjgf76pli2j4wd-databricks-sql-cli-0.3.3 \
  /nix/store/13vhirrs2cg7v5piq8h5yzybqz6w395s-python3.14-cli-helpers-2.15.2-dist \
  /nix/store/1qch5dsmvs40kk33cz8pmi7fg56ziwsj-python3.13-cli-helpers-2.15.2 \
  /nix/store/3ya8kvcd8aykjz5f7sazykycpgpg5jba-mycli-2.20.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ixjqq2rs7fcllsc3j4a7n6iib749qx0i-mycli-2.20.0-dist \
  /nix/store/vzr235aqn784d2s9qzzws4qlpdvzrh8i-python3.13-cli-helpers-2.15.2 \
  /nix/store/i190gzqpm89lkq0yagn9llh6c7icy9lj-databricks-sql-cli-0.3.3 \
  /nix/store/2rxk39dz72j6wxa675x8ixf243n7ajjc-python3.13-pgcli-4.7.1 \
  /nix/store/cigj6vmk3dxa7wvd7nwgxx1cwhlcfsda-python3.14-pgcli-4.7.1 \
  /nix/store/jaysl6y6qpyn4axcniz1lbyr2mch5svp-python3.14-rdbms-connect-1.0.7-dist \
  /nix/store/m1dydi9giw6fm5d3ndfizyjz3acn5q9b-python3.14-litecli-1.17.1 \
  /nix/store/w5qj6xikhnv337sfykpdkd6ip5wgippr-python3.14-rdbms-connect-1.0.7 \
  /nix/store/k61ms0f7vbyk5aanhi8knngybx0mmrgw-python3.13-litecli-1.17.1-dist \
  /nix/store/mr8ncbi89jdawj8bhbmy8h0i5nzjd3i8-python3.14-cli-helpers-2.15.2-dist \
  /nix/store/ypr9hjzyh6khdllp0n4ncjkz2hxmxbm7-python3.13-pgcli-4.7.1-dist \
  /nix/store/acy3mq29hayi60dbhwahv9h8adr8gazr-python3.14-cli-helpers-2.15.2 \
  /nix/store/43jzlmbr9pcmia7pnkhda4831zax25xf-python3.13-cli-helpers-2.15.2-dist \
  /nix/store/jskp3wr3ca0psmghb92jlpdh572jz4yv-python3.14-pgcli-4.7.1-dist \
  /nix/store/4s76xpx1z0vdq804225zmj2dhv0i655h-python3.13-litecli-1.17.1 \
  /nix/store/5qx3xmyycr71p9xg984jdg7bi5w17qqi-mycli-2.20.0 \
  /nix/store/a2zh6bmhcr687q76ca2xfm2kil24vfh1-litecli-1.17.1 \
  /nix/store/4a5y5wd2y7zxxff3v23nzx59yc0i84x2-python3.14-pgcli-4.7.1 \
  /nix/store/gh2mdw6flkwgyrqn3w4rabry11hdaw4c-databricks-sql-cli-0.3.3-dist \
  /nix/store/vbm4kmbzhaipkd21cizpgfli0xsxlr5p-python3.14-litecli-1.17.1-dist \
  /nix/store/sgnslvdwzfnxgzhd66kq95wa2kqhpv0p-python3.14-pgcli-4.7.1-dist \
  /nix/store/5gbjjcginyid7s1y2yjshc6k43g9m3nj-litecli-1.17.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/py0172cplhgmld3s8x2q6vnpcflms52m-python3.14-litecli-1.17.1-dist \
  /nix/store/zl0dsbrcgp9jv50279kh0n60dp0dimjs-litecli-1.17.1 \
  /nix/store/q4j1y7iy8al8agmkvz4srfw6sbjgiip5-python3.14-litecli-1.17.1 \
  /nix/store/4mchsz9cxyfvbg8b8zx9axzvc143409c-python3.14-cli-helpers-2.15.2-dist \
  /nix/store/4s8pb76fm2qq42cbz9fnfwlz55zg04dj-python3.13-cli-helpers-2.15.2 \
  /nix/store/n2zczp9miflkda35gpqzi4pvr4ldr8nf-python3.13-cli-helpers-2.15.2-dist \
  /nix/store/wvrplzw7x7wza3v91h0si2s4rab7crk6-python3.14-cli-helpers-2.15.2 \
  /nix/store/2g8j9jn5809lbqmg4s6sa0arysk3n8f4-mycli-2.20.0 \
  /nix/store/ifhi8cb0y4y200rblziwfyhwin9y1npi-python3.13-litecli-1.17.1 \
  /nix/store/gc4pfjs0j5d1dsklv6gvr1gal1wm21i1-databricks-sql-cli-0.3.3-dist \
  /nix/store/ps7c9bgf75zdbb1053ipcyvczf3yib2f-mycli-2.20.0-dist \
  /nix/store/2d36anxlsa24vgj2yr8cvxi3m6fca22z-databricks-sql-cli-0.3.3 \
  /nix/store/2bqys446lg0dmr4hfbilnjfnr7jgpxjj-python3.13-litecli-1.17.1-dist \
  /nix/store/q2z9gsccgly8xzzvlqxhz78mw7svxs4k-litecli-1.17.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- litecli
- mycli
- azure-cli-extensions.rdbms-connect
- pgcli
- python313Packages.cli-helpers
- python313Packages.litecli
- python314Packages.cli-helpers
- python314Packages.litecli
- python314Packages.pgcli
- python313Packages.pgcli
- databricks-sql-cli

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- litecli
- mycli
- azure-cli-extensions.rdbms-connect
- pgcli
- python313Packages.cli-helpers
- python313Packages.litecli
- python314Packages.cli-helpers
- python314Packages.litecli
- python314Packages.pgcli
- python313Packages.pgcli
- databricks-sql-cli

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- azure-cli-extensions.rdbms-connect
- pgcli
- python313Packages.pgcli
- python314Packages.pgcli

  :white_check_mark: 7 packages built:

- databricks-sql-cli
- litecli
- mycli
- python313Packages.cli-helpers
- python313Packages.litecli
- python314Packages.cli-helpers
- python314Packages.litecli
