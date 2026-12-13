From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] barrage, cuyo, kobodeluxe, lbreakout2 and 6 more: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 04:55:27 +0000
Message-ID: <601254.c7666279928@nixpkgs.nixlore.dev>
In-Reply-To: <601254@nixpkgs.nixlore.dev>
References: <601254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601254#issuecomment-7666279928
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601254`
Commit: [`04ec8bbde0bf6ae8b43404e877d39632d1e51696`](https://github.com/NixOS/nixpkgs/commit/04ec8bbde0bf6ae8b43404e877d39632d1e51696) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04ec8bbde0bf6ae8b43404e877d39632d1e51696..pull/601254/head))
Merge: [`a1a1e8baf3c6f3503acc91e2673add17e3719591`](https://github.com/NixOS/nixpkgs/commit/a1a1e8baf3c6f3503acc91e2673add17e3719591)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48973416503/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6pf8mj0adrsrkp9wj73pxgc70r5snzy1-vectoroids-1.1.2 \
  /nix/store/dmrgqb0pnaf4835f92p2r6bc7wdrfw13-kobodeluxe-0.5.1 \
  /nix/store/hdxniiq4xg42nxrf2030hyjih47ca12r-lpairs2-2.3.2 \
  /nix/store/8cwqd1cii7x8n5ykpxg5wbjxanii05fy-teeter-torture-2005-10-18 \
  /nix/store/1fizvlqlqrljsdpbfw2sfbsp7sfqm6wj-cuyo-2.1.0 \
  /nix/store/rrm2h0qc9n7pmczy4gv97bkil4c6qw77-lbreakouthd-1.2.4 \
  /nix/store/aqdcpiabfxaizlgqk42sky4g3qaqhfgy-lbreakout2-2.6.5 \
  /nix/store/r4h8nnlszq01x3nz8hl7998rlsms3hff-barrage-1.0.8 \
  /nix/store/5ih4gs7h3z9lcib4bc8n9gpaxhpjr4v7-3dpong-0.5 \
  /nix/store/5w0zpjwi81vd0jdw852dj47hh36dgf5k-njam-1.25
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rahcyw70ryxhkbip84wmgyvfsgw0zk6g-lbreakouthd-1.2.4 \
  /nix/store/db5586ady02aaaqbd76wx3fk74y6hg6y-lpairs2-2.3.2 \
  /nix/store/dlvl5zg3a2mk0gqdgl5vpbw5aglx5nqx-njam-1.25 \
  /nix/store/l3f5ihr408swyzpx4fnb1rxpdsd14dqk-vectoroids-1.1.2 \
  /nix/store/10d44v6fykdjvmffq9fkblj247lj9h3j-kobodeluxe-0.5.1 \
  /nix/store/96mc8g0pagph7crajz85nl9086b4pkr0-lbreakout2-2.6.5 \
  /nix/store/wipsim4ckdzawr6ksn08y0gm2bs5fvn6-3dpong-0.5 \
  /nix/store/5hma2lbhia79bmhrr4yp3jqwqr3198qi-cuyo-2.1.0 \
  /nix/store/szwx2y8lhc82lbi3v7ac8z8spc2wg80x-teeter-torture-2005-10-18 \
  /nix/store/jm4cr61a1zqanxllgq7ipacyywj9jc78-barrage-1.0.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mn3rawgvlr1jpzms0zj19z82xc5ck001-3dpong-0.5 \
  /nix/store/j6jdiylp0bl62npyh6f4dx90861syxkk-vectoroids-1.1.2 \
  /nix/store/7v6k864h86n0dbx61ikhag2m697lb066-teeter-torture-2005-10-18 \
  /nix/store/ka3ah26gaipb8cnwkspw9zd1avj6i3j7-barrage-1.0.8 \
  /nix/store/gb29a3r7pwrn3dn52xy4nc7f22zs0cvs-lbreakouthd-1.2.4
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- cuyo
- lbreakout2
- lbreakouthd
- lpairs2
- barrage
- pong3d
- teetertorture
- vectoroids
- kobodeluxe
- njam

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- cuyo
- lbreakout2
- kobodeluxe
- barrage
- njam
- pong3d
- teetertorture
- lpairs2
- vectoroids
- lbreakouthd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- barrage
- lbreakouthd
- pong3d
- teetertorture
- vectoroids
