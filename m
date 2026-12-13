From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hfst, omorfi, tuxclocker-plugins: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 12:39:51 +0000
Message-ID: <601519.c7672350161@nixpkgs.nixlore.dev>
In-Reply-To: <601519@nixpkgs.nixlore.dev>
References: <601519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601519#issuecomment-7672350161
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601519`
Commit: [`54a81194af14c7f1e8603cd87bf5eebc4a0a6324`](https://github.com/NixOS/nixpkgs/commit/54a81194af14c7f1e8603cd87bf5eebc4a0a6324) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54a81194af14c7f1e8603cd87bf5eebc4a0a6324..pull/601519/head))
Merge: [`d23db8e64ac156a4dc5941b645d1929fca2bb233`](https://github.com/NixOS/nixpkgs/commit/d23db8e64ac156a4dc5941b645d1929fca2bb233)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49023603413/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2afgkmx4qk9n9ysmhfjign8yqkg6kn41-tuxclocker-plugins-with-unfree-1.5.1-unstable-2026-08-19 \
  /nix/store/a6d2ghvzfdfjn1bni7hpf13xq0jd8657-tuxclocker-1.5.1-unstable-2026-08-19 \
  /nix/store/zjf4sjv84d17x8rwi9idjds71sabl1r2-python3.13-hfst-3.17.3 \
  /nix/store/lcb3znbkxvq5s4kbm16czlbcn85mk4ky-tuxclocker-plugins-1.5.1-unstable-2026-08-19 \
  /nix/store/gpcaq1vgwafi0h3wcghmbznjsnvqsnyw-python3.13-omorfi-0.9.9-dist \
  /nix/store/hb6896j79v3q27l98xm189pr288bkb7v-tuxclocker-1.5.1-unstable-2026-08-19 \
  /nix/store/h52i4aivzp87qvrnkc92b4fpzv4h652m-python3.13-hfst-3.17.3-dist \
  /nix/store/kpi3vz2izf51yf9fcp4mzl8f7hqcvzh2-python3.14-hfst-3.17.3 \
  /nix/store/68nj970ld070vkfbqzhfkgln3v5bbdks-python3.14-hfst-3.17.3-dist \
  /nix/store/f2nh62xrrqz77i67ggh5nr4l229cagl9-omorfi-0.9.9 \
  /nix/store/xdkxybp83dwdr0cm1skgjd5rmi4c79dc-python3.14-omorfi-0.9.9-dist \
  /nix/store/b9ncx3qwlpagnrz18xh35wnildsg2anp-python3.14-omorfi-0.9.9 \
  /nix/store/qz8yhr57m4fxi8kf6j68c73731i69rjy-hfst-3.17.3 \
  /nix/store/x5591z2wv06mbbks1y0nys1injybja7x-python3.13-omorfi-0.9.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b8diwk8vx9b0q5b9mqk87vhcsf2pnca4-tuxclocker-plugins-1.5.1-unstable-2026-08-19 \
  /nix/store/vak17dh9jv471va06f0qaqjfw8a5drxg-python3.14-hfst-3.17.3-dist \
  /nix/store/41ibh7dh5anx9rmvqrv33diqzz4wmlzd-tuxclocker-1.5.1-unstable-2026-08-19 \
  /nix/store/canj6k9xjnyxc5v05k8lq6nzwb198m06-omorfi-0.9.9 \
  /nix/store/n1q470i7lsncxj7zrs3nx0cjmnnm8dwz-tuxclocker-plugins-with-unfree-1.5.1-unstable-2026-08-19 \
  /nix/store/84nl48a6i36w7d1cjjybjp4k51apy6dg-python3.13-omorfi-0.9.9-dist \
  /nix/store/bv8g2pi8jlgar3xrvgpxgyxl7zv5hh3k-python3.14-omorfi-0.9.9-dist \
  /nix/store/kvhh5lwqhw4v17glg6ywksdpggr2cna7-python3.13-hfst-3.17.3-dist \
  /nix/store/bfrlqf895slgib923gc8agy445abx9lh-python3.13-omorfi-0.9.9 \
  /nix/store/xm15k5br18mjjs276rjr2dnmn63shhb8-hfst-3.17.3 \
  /nix/store/5bnk6y3js914m2n3la8vpkv03ibaq10j-tuxclocker-1.5.1-unstable-2026-08-19 \
  /nix/store/gmcz9i7ygid3lzj51qm4vl4g27zl2hga-python3.14-hfst-3.17.3 \
  /nix/store/n7yc4rjl6cmilvxqr9ywbkp7drcqjgnk-python3.14-omorfi-0.9.9 \
  /nix/store/cgas3im5knsgc5faqpckz7g31w4rqfsv-python3.13-hfst-3.17.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iv6ksnawxi5qx8mmg22a8dzpvnyv4bkz-hfst-3.17.3 \
  /nix/store/8nqk28499swl3nglir374kbapdc31ka0-python3.13-omorfi-0.9.9-dist \
  /nix/store/3d7hwl8m323aj2rgkxw9fh530540nxjl-python3.14-hfst-3.17.3 \
  /nix/store/30xnmhxi9iswwf8iizbc3c344n03mhdk-python3.14-omorfi-0.9.9-dist \
  /nix/store/q4gbx76gffwmy7kbzm6860lzdwkiqkpb-omorfi-0.9.9 \
  /nix/store/1abxbw2nwp1c6a2g27amd9j8achxanp7-python3.13-hfst-3.17.3-dist \
  /nix/store/fc916mj28r200sq3hzk4d5lwm31hz54z-python3.14-omorfi-0.9.9 \
  /nix/store/6h16y5apyjb6r13cc84f18vqp3ggvvgb-python3.13-hfst-3.17.3 \
  /nix/store/rzsd0dh2zk3chfq42hdnbv69s67qdzff-python3.13-omorfi-0.9.9 \
  /nix/store/wm2jpmhjs44c3kwv1cbyxwqgbad24sx8-python3.14-hfst-3.17.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- hfst
- python313Packages.hfst
- python313Packages.omorfi
- omorfi
- python314Packages.hfst
- python314Packages.omorfi
- tuxclocker-plugins
- tuxclocker-without-unfree
- tuxclocker-plugins-with-unfree
- tuxclocker

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- hfst
- omorfi
- python314Packages.hfst
- python314Packages.omorfi
- python313Packages.hfst
- python313Packages.omorfi
- tuxclocker-plugins
- tuxclocker-plugins-with-unfree
- tuxclocker-without-unfree
- tuxclocker

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- hfst
- omorfi
- python313Packages.hfst
- python313Packages.omorfi
- python314Packages.hfst
- python314Packages.omorfi
