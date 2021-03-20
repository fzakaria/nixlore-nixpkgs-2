From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.16.12 -> 9.16.13
Date: Sat, 20 Mar 2021 02:45:28 +0000
Message-ID: <117003.c803231410@nixpkgs.nixlore.dev>
In-Reply-To: <117003@nixpkgs.nixlore.dev>
References: <117003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117003#issuecomment-803231410
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117003` at 60249937 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build (new failures):

- dwm-status <https://gist.github.com/23d8dd71cc058d736330330b2d61785b>
- xed-editor <https://gist.github.com/53cca36e855d47fe9823b70b05a8bb53>

  2 packages skipped due to time constraints:

- bind
- dig (dnsutils)

  19 packages built successfully:

- autofs5 <https://gist.github.com/9ed9ac42644f9610c29d8ee8e6338cbe>
- bashSnippets <https://gist.github.com/0a2a18cc272f0f5c8a522eded83463c7>
- blueberry <https://gist.github.com/a4af6ec55ed401d3a092e6aead837888>
- cinnamon.cinnamon-common <https://gist.github.com/e315e511bef6a15541ba8e9e904c3b76>
- cinnamon.cinnamon-screensaver <https://gist.github.com/9dea9bad079b1e04d4f743d33a5dc876>
- cinnamon.cinnamon-session <https://gist.github.com/a0399ea17b595e2c07872aa973c965e3>
- cinnamon.cjs <https://gist.github.com/ea4b9e0d5b9031a5c4b5e1ba86631fbd>
- cinnamon.nemo <https://gist.github.com/223af133640a641eae98005990eda5df>
- cinnamon.warpinator <https://gist.github.com/109c0828e83f9eff8b3eb9c17b9edd8b>
- cinnamon.xapps <https://gist.github.com/538dace0e82de06f4bf3208bfc18aa06>
- cinnamon.xviewer <https://gist.github.com/d7ae9a93317f383478d8d6cbbc80d45f>
- host <https://gist.github.com/43e98e247dcdb6a5396bad4c72a30eee>
- inxi <https://gist.github.com/659e4945e3cb33b9cbd998cc10d68068>
- monitoring-plugins <https://gist.github.com/cad53b482e73d64c26cd2db60ef3d5a8>
- python38Packages.xapp <https://gist.github.com/6fe9e0768f5730f0d78e8124c55d1f89>
- python39Packages.xapp <https://gist.github.com/dcb095e636fc43f3c657a591594d55bc>
- sssd <https://gist.github.com/fb86b8ed6a4de8e8bfd69f83e9d1f5b4>
- twa <https://gist.github.com/bb4c4f6d2546f49debfb15212711ac16>
- xplayer <https://gist.github.com/0a7f35fd147f230f30646898bd5bf883>

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/dns/bind/default.nix:23:5:
```
   |
23 |     ./dont-keep-configure-flags.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/dns/bind/default.nix:24:5:
```
   |
24 |     ./remove-mkdir-var.patch
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/servers/dns/bind/default.nix:1:34:
```
  |
1 | { config, stdenv, lib, fetchurl, fetchpatch
  |                                  ^
```
