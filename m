From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cli-helpers: 2.15.1 -> 2.15.7
Date: Sat, 31 Oct 2026 07:17:40 +0000
Message-ID: <522156.c6540521271@nixpkgs.nixlore.dev>
In-Reply-To: <522156@nixpkgs.nixlore.dev>
References: <522156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522156#issuecomment-6540521271
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031071740.OdzIUomBI1qzTIt55A_6H48BkeXMhlitnfpKZJZOcHU@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 522156`
Commit: [`8a8488dd8ce8673d7e28a40d0d22b4efa9fac913`](https://github.com/NixOS/nixpkgs/commit/8a8488dd8ce8673d7e28a40d0d22b4efa9fac913) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8a8488dd8ce8673d7e28a40d0d22b4efa9fac913..pull/522156/head))
Merge: [`6101f36e463d973a476f1d38d4a33622123d68c5`](https://github.com/NixOS/nixpkgs/commit/6101f36e463d973a476f1d38d4a33622123d68c5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41176844768/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ncsn2mvghzyh7aniy2ndjjwgk6k6frsg-python3.14-rdbms-connect-1.0.7 \
  /nix/store/d69sxzlvh92ylaxzpq7df0is12cih4di-python3.13-cli-helpers-2.15.3-dist \
  /nix/store/9favca3snjiq2x20bask4jdald708qgd-python3.13-cli-helpers-2.15.3 \
  /nix/store/ljkr4irqd128ks103as1ycbwxc1m1p4d-python3.14-pgcli-4.7.1 \
  /nix/store/dinn08b89f5hk0c6si6vij5v831cyl1d-mycli-2.20.0 \
  /nix/store/ydw574399b3ylscbihqip5mn2mqsacb5-python3.14-litecli-1.17.1 \
  /nix/store/bk1xcaf33y7lkysrd6bzj69wz2ifsjlj-databricks-sql-cli-0.3.3 \
  /nix/store/cvjjh121n12wwwqa9m7agf6bmgplmk26-python3.13-pgcli-4.7.1-dist \
  /nix/store/1qfx0zz4a9c1n76im22pr86y42kblw8k-python3.13-litecli-1.17.1-dist \
  /nix/store/rlr1rc0sjm6p6i733wvgdm35pgljy1df-python3.14-cli-helpers-2.15.3 \
  /nix/store/k5xw7vdicaas7j7yangzrh5ya3kzyrwl-mycli-2.20.0-dist \
  /nix/store/3knvx6ckl9jzadi640k2a4491y0hl9sj-python3.13-litecli-1.17.1 \
  /nix/store/xa2030jj538zfvgdmi7m9jsxkfczvl0n-python3.14-pgcli-4.7.1-dist \
  /nix/store/fc2bm39i8craid0av60svn25f2mydfwr-python3.13-pgcli-4.7.1 \
  /nix/store/jhz6g3lz0xbmp6npn5lnn17fq6xkr19w-litecli-1.17.1-dist \
  /nix/store/xh8fh76jvwccchv13bhp7hfvfc9h4gdf-python3.14-pgcli-4.7.1 \
  /nix/store/jq9vp8kdd1mlq3nlvpcpj01w9pgbsw7b-python3.14-litecli-1.17.1-dist \
  /nix/store/1jaqkyij1f9wvcwqk0vxdhf64k72cp1n-python3.14-rdbms-connect-1.0.7-dist \
  /nix/store/hslfa4bnc50xbq4vgml67v76krjvnxb3-litecli-1.17.1 \
  /nix/store/kafiqzhhwsbqr2j28dmpsl2n7q96yhsv-python3.14-cli-helpers-2.15.3-dist \
  /nix/store/683wbwxyqdjf5ilsyjir8i4hbnsmv21m-python3.14-pgcli-4.7.1-dist \
  /nix/store/m6gb7q8bqb1wsv1132m6rv23kzj0w4y7-databricks-sql-cli-0.3.3-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/agjg5lx76x4ndl4nifcr3dm47h3bsrcq-python3.14-rdbms-connect-1.0.7 \
  /nix/store/rk0v2pl38qiyscmw1xr4hnv2nm6isxdy-python3.14-cli-helpers-2.15.3 \
  /nix/store/52zlkxi49ghfyhgqh7awlqj2d3nl24xq-python3.13-pgcli-4.7.1-dist \
  /nix/store/j755wxfbh5q6ynphvyc4zkmz9kw33dpp-databricks-sql-cli-0.3.3-dist \
  /nix/store/ln94lgvx023p23jzcqz11xbb3qg12qi5-python3.13-cli-helpers-2.15.3-dist \
  /nix/store/74q2i4qrwqa8yy7l4zb6iqbgwa7krjs9-python3.14-pgcli-4.7.1-dist \
  /nix/store/9q4sv6y539m04nprrvh63kkza63bdkhn-python3.14-pgcli-4.7.1 \
  /nix/store/y0k0bpvscc75vl1p30239j9sim13s790-litecli-1.17.1-dist \
  /nix/store/r8r5p90wkv83zxz85amlvy1mmkgy2nk7-python3.13-litecli-1.17.1 \
  /nix/store/n5gslf1zg03bqa50g7hrqk0ray80jwv7-python3.14-rdbms-connect-1.0.7-dist \
  /nix/store/x2q166zdf0ldisgbqndlbhsxmidvx9sy-mycli-2.20.0-dist \
  /nix/store/darpcxfhvgwiy18ccwrdn8difcaczdz7-litecli-1.17.1 \
  /nix/store/hm44r2d3m3nf5fsnz6wkpis6qmbxgfbw-python3.13-litecli-1.17.1-dist \
  /nix/store/1hkywk6dia0rwhlfz74ls3sbhpsl7p43-python3.14-pgcli-4.7.1-dist \
  /nix/store/1bfg0r68a9l4k602f7p130cskd248phq-python3.13-pgcli-4.7.1 \
  /nix/store/50wggdf54k3hbly9m0cln3j19gxaqw9c-python3.14-pgcli-4.7.1 \
  /nix/store/5s1vlqa1vbgmplwx3qksypc1y1r1ksgf-python3.14-litecli-1.17.1 \
  /nix/store/0978y349brkyh8kbfpvh9h6j2vbxx7h0-python3.14-litecli-1.17.1-dist \
  /nix/store/7ws2x94p36mbxhqq1ic528gi0gmb8jy5-mycli-2.20.0 \
  /nix/store/hzahymhchksx8hjzj94wy1qvxw7pjjx5-databricks-sql-cli-0.3.3 \
  /nix/store/gjghxd1prjgyygbi96xccv4cvaq4336k-python3.14-cli-helpers-2.15.3-dist \
  /nix/store/76fmm3jr1zkcvr562w1z3xmhak4fk71p-python3.13-cli-helpers-2.15.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h1a9gbmsihsms3a9wj5yrr447061lkhi-python3.14-litecli-1.17.1-dist \
  /nix/store/rilpknl3d3jnw1d7l27fb9wy5jjmy58q-litecli-1.17.1 \
  /nix/store/v1c2dwag5gj5g7ngghd7dnw4vzwkqmcp-python3.14-litecli-1.17.1 \
  /nix/store/d01hkhy7gjwnpzg6s0qjl7lb0z1nxmm4-python3.14-cli-helpers-2.15.3-dist \
  /nix/store/h2xsj3kpjgypkdyqxxbjv7sk42cy3w7w-python3.13-cli-helpers-2.15.3 \
  /nix/store/6gfwd5j720acbqzwzs5p0g6mbnl8712s-python3.13-cli-helpers-2.15.3-dist \
  /nix/store/nxdhjjdjpg5nmc3zxq739dnx4a4ymd58-python3.14-cli-helpers-2.15.3 \
  /nix/store/zjsrvykangqf9p3jl4kzk87i8nd7c3r3-mycli-2.20.0 \
  /nix/store/4229zlx7w93sh916nrfqn38m94lvgp3d-python3.13-litecli-1.17.1 \
  /nix/store/c33s6wrzcaxl72swj6djrnbdxws2s368-databricks-sql-cli-0.3.3-dist \
  /nix/store/vd54qr6xjsjlcysfvyjy0d5liid1h3ag-mycli-2.20.0-dist \
  /nix/store/r3k6r6gyx7cwbr8m5hczwav99m83bf1c-databricks-sql-cli-0.3.3 \
  /nix/store/a8111wbckmhcm4khd3ldv4w2smimn1s5-python3.13-litecli-1.17.1-dist \
  /nix/store/6wsxnng9lmb3fksi4xf5h5nvyaqgvcfa-litecli-1.17.1-dist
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
- databricks-sql-cli
- python313Packages.pgcli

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
