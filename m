From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.microsoft-kiota-authentication-azure: 1.19.0 -> 1.19.1
Date: Sun, 13 Dec 2026 22:21:05 +0000
Message-ID: <601786.c7681554735@nixpkgs.nixlore.dev>
In-Reply-To: <601786@nixpkgs.nixlore.dev>
References: <601786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601786#issuecomment-7681554735
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601786`
Commit: [`ed096b2b99b2812554c541bd3cc4bb7fa45f936c`](https://github.com/NixOS/nixpkgs/commit/ed096b2b99b2812554c541bd3cc4bb7fa45f936c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed096b2b99b2812554c541bd3cc4bb7fa45f936c..pull/601786/head))
Merge: [`e6afd2121136440b7a78a2fe22cb4d10c8709553`](https://github.com/NixOS/nixpkgs/commit/e6afd2121136440b7a78a2fe22cb4d10c8709553)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49166730984/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qcx13hmrgd848h81p9dfh83gx5jddssc-python3.14-parsedmarc-11.0.4 \
  /nix/store/p3h4jb3irivbs6gynqhlcwwrb4bqrn6p-python3.13-msgraph-core-1.5.3 \
  /nix/store/nbnm8088dbzjvk1fw5pksnx7msjz6xr8-scoutsuite-5.14.0 \
  /nix/store/4q9idrxjqvymcrx7gci0fwmr6vm7hv6k-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/yspr4vvdnh7h99r13ylnkxnwkj5pb2mp-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/y1ivi7x3cjzj3gy32wd72vpk5xgsvl8n-python3.13-microsoft-kiota-authentication-azure-1.19.1 \
  /nix/store/5sb3zy3alr9n4nfwf4nggh7ay04vnq84-python3.14-parsedmarc-11.0.4 \
  /nix/store/qxaayxfgnzmgrkhj5wkxfq0wgrl6dlh2-prowler-5.54.0-dist \
  /nix/store/vz3dg3dh31baa8shhv9hny1m38klr454-prowler-5.54.0 \
  /nix/store/348lnjjw6s5chv8d0wyg9qf2k4r3wfsw-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/yy2v53x04ljpcpjaphyn2047bip5zs15-python3.14-mailsuite-2.3.7-dist \
  /nix/store/5kryz1fxjjdp16rhhpn503crc9cjkswi-python3.14-msgraph-sdk-1.67.0-dist \
  /nix/store/g2pxpfmyc85cv2d453crgnk1s16qk92y-scoutsuite-5.14.0-dist \
  /nix/store/n2b13lzbrmsvpv4p7d7s8c8jwavwgrcd-python3.13-msgraph-sdk-1.67.0 \
  /nix/store/d6gyifbjhry4rhw1dw0i6099wxg6vv3n-python3.13-mailsuite-2.3.7-dist \
  /nix/store/i8q7hzsc187r46bcwxqi21dffsaqxbzp-python3.13-msgraph-core-1.5.3-dist \
  /nix/store/va8w0pv3ngmsfsh7aa4rqxi70pns81b9-python3.13-microsoft-kiota-authentication-azure-1.19.1-dist \
  /nix/store/42z8nqpg4147kgy15gp54i5bx66693r4-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/x8z1a7a999ygnjfj2xkvwpdjs87svgpy-python3.13-parsedmarc-11.0.4 \
  /nix/store/3rcdqmiiajg3y0i1pyqflkvcflhvwn22-python3.13-mailsuite-2.3.7 \
  /nix/store/m1p1brbqkx6sicw4z0fv6vqdxsl2dl14-python3.14-microsoft-kiota-authentication-azure-1.19.1-dist \
  /nix/store/hyhw532bw6dcl72wgy4c77yfh9n4rih8-python3.14-microsoft-kiota-authentication-azure-1.19.1 \
  /nix/store/fgz07hijqnqnv4svb7f3a1bccwcvpz1y-python3.14-mailsuite-2.3.7 \
  /nix/store/8rsim2n3hcla2y868a3jin5rzqb4vlld-python3.14-msgraph-core-1.5.3 \
  /nix/store/s52nlvi868sm0v3al9xq3acif3pxj8x8-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/35kxy2f13m638fnr81vj4y053jglinc8-python3.13-msgraph-sdk-1.67.0-dist \
  /nix/store/7l3nqm5rcynf74l3lb6wkysj8anw8dc9-python3.14-msgraph-core-1.5.3-dist \
  /nix/store/myic9zmyvhcs06wj226yxb8pvani814f-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/b7mf4h1a17hqwch1fim4cisd7ycnwiq0-python3.14-msgraph-sdk-1.67.0
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cartography

  :white_check_mark: 13 packages built:

- parsedmarc
- prowler
- python313Packages.mailsuite
- python313Packages.microsoft-kiota-authentication-azure
- python313Packages.msgraph-core
- python313Packages.msgraph-sdk
- python313Packages.parsedmarc
- python314Packages.mailsuite
- python314Packages.microsoft-kiota-authentication-azure
- python314Packages.msgraph-core
- python314Packages.msgraph-sdk
- python314Packages.parsedmarc
- scoutsuite
