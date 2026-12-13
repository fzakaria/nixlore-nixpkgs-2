From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] door-knocker, kdiskmark, os-prober: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 00:02:53 +0000
Message-ID: <601581.c7662467870@nixpkgs.nixlore.dev>
In-Reply-To: <601581@nixpkgs.nixlore.dev>
References: <601581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601581#issuecomment-7662467870
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601581`
Commit: [`c6446a17bd839d563455a34fd940dd007175b56f`](https://github.com/NixOS/nixpkgs/commit/c6446a17bd839d563455a34fd940dd007175b56f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c6446a17bd839d563455a34fd940dd007175b56f..pull/601581/head))
Merge: [`cb67a3743bac2ec07886b7a2781a05586ec9d320`](https://github.com/NixOS/nixpkgs/commit/cb67a3743bac2ec07886b7a2781a05586ec9d320)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49041904066/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kykz459l7cjq7q430gczqb9r6r5n4ghm-calamares-3.4.2-debug \
  /nix/store/0xy39dzqswc3s082jb9f9cd2yhm3ki46-os-prober-1.85 \
  /nix/store/hgqchjcr46dgf4scd6lxk037zyv042aj-kdiskmark-3.3.0 \
  /nix/store/wl8fr02iyqiksx5pxxkayrrprxcrw0ld-calamares-3.4.2-debug \
  /nix/store/lw4pzbwnxn4cbairpn9xdcgr8ci7fhr2-calamares-3.4.2 \
  /nix/store/d2yysmg70npn6lsb6gb7wipr28nx5xlg-calamares-3.4.2 \
  /nix/store/31fzjl1liq9y8iya85bbfdd65b54bvwf-door-knocker-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fjamyjbpw882b4qxkzgcf943mbav5aa7-calamares-3.4.2-debug \
  /nix/store/0kbr831a3s0k6djxinapaszmjnri35d3-door-knocker-0.9.0 \
  /nix/store/q8h085h258apqsrk97vhsysc62vlrgah-calamares-3.4.2-debug \
  /nix/store/9dfifj6gfs5ns89i2nwym7yzmxasvizm-os-prober-1.85 \
  /nix/store/jxsn0yw1l939r5g5j112mbavn6j7rqb4-calamares-3.4.2 \
  /nix/store/az0ilc0xwdxpvrnffrhs8xwk276bsr5n-kdiskmark-3.3.0 \
  /nix/store/z8bdm495hh965ig6rx3d5zj2cs2w5ja8-calamares-3.4.2
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- door-knocker
- kdiskmark
- os-prober
- calamares
- calamares-nixos

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- door-knocker
- kdiskmark
- os-prober
- calamares
- calamares-nixos
