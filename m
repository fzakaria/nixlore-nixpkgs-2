From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cuetools, shntool, uqm: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 19:38:14 +0000
Message-ID: <601511.c7679016055@nixpkgs.nixlore.dev>
In-Reply-To: <601511@nixpkgs.nixlore.dev>
References: <601511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601511#issuecomment-7679016055
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601511`
Commit: [`a5ce1ae62b1c9fa78e5ae90c284e1ef3bd6aec00`](https://github.com/NixOS/nixpkgs/commit/a5ce1ae62b1c9fa78e5ae90c284e1ef3bd6aec00) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a5ce1ae62b1c9fa78e5ae90c284e1ef3bd6aec00..pull/601511/head))
Merge: [`66ddf39729ca52e548495fb482b7bd74dfeff4cb`](https://github.com/NixOS/nixpkgs/commit/66ddf39729ca52e548495fb482b7bd74dfeff4cb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49153637124/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x0p546lvqlfiv2ps75kl15y76k9wgzhs-cuetools-1.4.1 \
  /nix/store/52k8l1h5z6rsc5qxnb7pwdh4ifwx9abf-uqm-0.8.0 \
  /nix/store/5g4gq9sc1sqcl9vilnx59axicl37slv4-shntool-3.0.10+git20130108.4ca41f4-1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m9ncbyp4j6vm5smi1fhprb3zrj8kdnkm-shntool-3.0.10+git20130108.4ca41f4-1 \
  /nix/store/xwcfmsv1zbln5z4yhfaqs4ji3qcwlknj-cuetools-1.4.1 \
  /nix/store/50j70fqbq4xhmpm2in1bmrl46gi9z333-uqm-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nf9md5lkbahvkqhnw6p4rxh9rz5sbd8g-cuetools-1.4.1 \
  /nix/store/42kc72yklx97qfs7zbcy8jgnj8s2hn5x-shntool-3.0.10+git20130108.4ca41f4-1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- shntool
- cuetools
- uqm

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- shntool
- cuetools
- uqm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- cuetools
- shntool
