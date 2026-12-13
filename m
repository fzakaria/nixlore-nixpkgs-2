From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] livekit-libwebrtc, shaka-packager, tenacity: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 12:27:42 +0000
Message-ID: <601304.c7672180553@nixpkgs.nixlore.dev>
In-Reply-To: <601304@nixpkgs.nixlore.dev>
References: <601304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601304#issuecomment-7672180553
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601304`
Commit: [`e75696027f1aba784b8ad23730c8c00558ef5619`](https://github.com/NixOS/nixpkgs/commit/e75696027f1aba784b8ad23730c8c00558ef5619) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e75696027f1aba784b8ad23730c8c00558ef5619..pull/601304/head))
Merge: [`142d6fec012942003d28bd184063043e115cc200`](https://github.com/NixOS/nixpkgs/commit/142d6fec012942003d28bd184063043e115cc200)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48981348416/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b4fryggkqrn6k18lm5w8064j9n187a12-tenacity-1.3.4 \
  /nix/store/2nkal8h5pqyg4csh0k41jmf4z2apnwsm-zeditor \
  /nix/store/mjm9yc8wlsdb3c303bggx1a77ibm7jp7-livekit-libwebrtc-137-unstable-2026-03-12 \
  /nix/store/pdf5nx2mcd774ncyc8rgwvcr9vasapx4-dash-mpd-cli-0.2.35 \
  /nix/store/dwrabihbszkynsxyyilh08d5kfwm00vf-zed-editor-1.32.0 \
  /nix/store/4ymlzmafx41xhplmw9pnwccfrq6hmqlz-shaka-packager-3.9.3 \
  /nix/store/p6nif11v01nn4cfbcviaqmvxm1zlggkd-zed-editor-1.32.0-remote_server \
  /nix/store/7k8a1mgv9vkkxyalncq6h1641k785nbi-livekit-libwebrtc-137-unstable-2026-03-12-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0dd2nqw4c5dpxi1s5sih22cjrpgxk90f-tenacity-1.3.4 \
  /nix/store/l890l0m2dqidhvmhl2w8fww8x7d449z9-zeditor \
  /nix/store/68slq35ah3ihb8hx2vsfhk4yksg0142l-livekit-libwebrtc-137-unstable-2026-03-12 \
  /nix/store/x4yfzpyp06hqqym7cfgys0s6hr3ljwr3-shaka-packager-3.9.3 \
  /nix/store/07yh9l37bd0pxpp12b2wwc2fjxp8prqc-dash-mpd-cli-0.2.35 \
  /nix/store/5x0zdvqbyaa7jlfd17mrzpjvzc127nkx-zed-editor-1.32.0 \
  /nix/store/52h62dlr5rrxh28rg6wkx1j69nqgbn4g-zed-editor-1.32.0-remote_server \
  /nix/store/ifj8i9hsjh07jayxf889h5wmjq3xd3qn-livekit-libwebrtc-137-unstable-2026-03-12-dev
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g9012nnn2xm5wjiwr3qql93b407mbmf1-livekit-libwebrtc-137-unstable-2026-03-12-dev \
  /nix/store/8bwrfckiqlq17vha90ih00wdv58pb1i4-shaka-packager-3.9.3 \
  /nix/store/mkzflh7azq81x8yaan03pzavqnfq2k6b-zed-editor-1.32.0 \
  /nix/store/bzalampi4igmggmc9waza4yvvzi509gc-livekit-libwebrtc-137-unstable-2026-03-12 \
  /nix/store/kz4w7f9shb4lbrkl7z6zfmj5p9fk6l5z-zed-editor-1.32.0-remote_server \
  /nix/store/n2y89d9jvwgmb2xxcxj5m219d0xx0vnj-tenacity-1.3.4 \
  /nix/store/gmi7rcyjvq1f3x5x98xvb8f8fw4vkxjn-dash-mpd-cli-0.2.35
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- shaka-packager
- dash-mpd-cli
- livekit-libwebrtc
- zed-editor
- zed-editor-fhs
- tenacity

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- shaka-packager
- dash-mpd-cli
- livekit-libwebrtc
- zed-editor
- zed-editor-fhs
- tenacity

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- dash-mpd-cli
- livekit-libwebrtc
- shaka-packager
- tenacity
- zed-editor
