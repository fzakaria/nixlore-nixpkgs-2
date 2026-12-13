From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] ani-skip, emojify, imgurbash2, psql2csv and 8 more: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:30:54 +0000
Message-ID: <601313.c7670596190@nixpkgs.nixlore.dev>
In-Reply-To: <601313@nixpkgs.nixlore.dev>
References: <601313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601313#issuecomment-7670596190
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601313`
Commit: [`b39d05d77f2e9a11f319eaa689a07c6fcebe060a`](https://github.com/NixOS/nixpkgs/commit/b39d05d77f2e9a11f319eaa689a07c6fcebe060a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b39d05d77f2e9a11f319eaa689a07c6fcebe060a..pull/601313/head))
Merge: [`078e86c7b96ce19fb7bfdd1854da1d7cc5a96106`](https://github.com/NixOS/nixpkgs/commit/078e86c7b96ce19fb7bfdd1854da1d7cc5a96106)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48981829215/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/46zpvf1xsszlv5y077zv2r2wd5gycm23-todo.txt-cli-2.13.0 \
  /nix/store/1fmagig4rkajwrrdx3qfn9p1v3d5bk5l-wtwitch-2.6.3 \
  /nix/store/zwi13ah1rwjjipb2nja554f5zmvyyvlz-todofi.sh-1.0.0 \
  /nix/store/2cashams6g1b809hky8xfz4f5wi329s7-surfraw-2.3.0 \
  /nix/store/rwbiz9v28yfiq6pa6a9pc9z7lxia1dah-translate-shell-0.9.7.1 \
  /nix/store/xd298lmw6g9nwssgs9s079vnw1nxjbn5-imgurbash2-3.3 \
  /nix/store/c340l1m83wag8fk6jfqmqz2i49lmpvyy-screenfetch-3.9.9 \
  /nix/store/2f0zwr7j8g0rq9l0jda9syia94fqq53n-script-directory-1.1.0 \
  /nix/store/9acmlf5kyhdmq7wbphjh3cz7zmskxw2k-screenfetch-3.9.9-doc \
  /nix/store/6gb76y37wd125lv2wb091qj9vkf1vzm1-emojify-2.2.0 \
  /nix/store/75zcihq5p12cdmdn8xhbh5w14da02lj6-with-0-unstable-2018-03-20 \
  /nix/store/12xl3xj5nhhi8ax2yc0czvyk6qcshdrf-ani-skip-1.2.1 \
  /nix/store/ljj7va66zh7rw8h49xrs1y51j2hjcy3b-theme-sh-1.1.5 \
  /nix/store/8mk39ql2w0kmivj2r05cmc9nf271hyzf-psql2csv-0.12 \
  /nix/store/0ixhvb7as1943fjrsaai960yn9vwbg9j-screenfetch-3.9.9-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/krv2jjn481jwshy3vn2cwf4ky9fm1r9i-psql2csv-0.12 \
  /nix/store/11cjdb0dnasgyv3fha5732a6rs10g22i-with-0-unstable-2018-03-20 \
  /nix/store/hd8514pnl4shg0pfhkdrbl0kqrsklxdy-surfraw-2.3.0 \
  /nix/store/ww1bxg8f64qphjvmk7nacqyrjb64ds5j-screenfetch-3.9.9 \
  /nix/store/fi39j8drm820c56zl86blsjybn0ppgml-todofi.sh-1.0.0 \
  /nix/store/p2p0kzkjmjzv6881jjz952kwkmgfwkz3-emojify-2.2.0 \
  /nix/store/qc2g6iflj594g1yy2rx5407f2my6g0kx-wtwitch-2.6.3 \
  /nix/store/pmxilh7cc64qih4qdvyrbsiijvf8zky0-todo.txt-cli-2.13.0 \
  /nix/store/j744ghz85jpbdhwghmfaza85p9wpal0n-imgurbash2-3.3 \
  /nix/store/08vk168bvn1vcx3fp4zwm0lp2knrfdf5-translate-shell-0.9.7.1 \
  /nix/store/yz4ry41hwdwx9azljspws5n399d7s18z-screenfetch-3.9.9-man \
  /nix/store/xah9kdq114lvar6rrrjjkdhbxi42hs01-screenfetch-3.9.9-doc \
  /nix/store/s0ir20ggw60jfwnjmva2hq4f72dbasvc-theme-sh-1.1.5 \
  /nix/store/n3dh896jyzrvnhzjxicc12sjkqwclvx6-ani-skip-1.2.1 \
  /nix/store/4fkq33vbkq0l9hh8f9qafap9fzw4aax3-script-directory-1.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hkr16m2ny7jzn78a38i2hdkfzyk6z8yv-todo.txt-cli-2.13.0 \
  /nix/store/ax1klshfpky1apdxm0cv3pffhm4qmp87-ani-skip-1.2.1 \
  /nix/store/yhrakc2v9yaj5ykfazyjyk8f8kwgjnqk-surfraw-2.3.0 \
  /nix/store/n4wdnl0vvv68dqgs45igy1crcnf211ar-script-directory-1.1.0 \
  /nix/store/dk0dva4z5p0wfqgcz42apm88h5agii90-with-0-unstable-2018-03-20 \
  /nix/store/clr16vgbps8ml4ngj3gdwjmwq1ga3n4x-imgurbash2-3.3 \
  /nix/store/2fgllmdsizypkrawx73m6c3czw688y0n-screenfetch-3.9.9-doc \
  /nix/store/3a4142j35wz333g3jh34z5akhxs2l5ly-wtwitch-2.6.3 \
  /nix/store/qkx8zl4i4c48iimkzdgvwa3gzkravqfi-screenfetch-3.9.9 \
  /nix/store/fb3sisaczgcg1419h1miilb7iia0kflj-theme-sh-1.1.5 \
  /nix/store/zdbyha3f09cy1hvdw21dmcbavqd51igs-translate-shell-0.9.7.1 \
  /nix/store/snf0kqwxp7ziqsvjva9bpbxfsclfh84n-emojify-2.2.0 \
  /nix/store/myhp7qavwkmmv7qjs8sz38amjs4bhyba-screenfetch-3.9.9-man \
  /nix/store/s0pab1xq2hs05mkzssdjw7zb4fzsr2dr-psql2csv-0.12
```
---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- emojify
- imgurbash2
- screenfetch
- script-directory
- surfraw
- theme-sh
- todo-txt-cli
- ani-skip
- translate-shell
- with-shell
- psql2csv
- todofi-sh
- wtwitch

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- emojify
- imgurbash2
- screenfetch
- ani-skip
- psql2csv
- theme-sh
- todo-txt-cli
- surfraw
- script-directory
- with-shell
- translate-shell
- todofi-sh
- wtwitch

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 12 packages built:

- ani-skip
- emojify
- imgurbash2
- psql2csv
- screenfetch
- script-directory
- surfraw
- theme-sh
- todo-txt-cli
- translate-shell
- with-shell
- wtwitch
