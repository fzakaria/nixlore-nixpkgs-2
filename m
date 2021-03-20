From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapbox-gl-native: use upstream version plus patch
Date: Sat, 20 Mar 2021 19:35:56 +0000
Message-ID: <117052.c803452400@nixpkgs.nixlore.dev>
In-Reply-To: <117052@nixpkgs.nixlore.dev>
References: <117052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117052#issuecomment-803452400
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117052` at 1f0e9124 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- mapbox-gl-native <https://gist.github.com/4ecb96e8a92e8d1d08897937137e40e6>
- mapbox-gl-qml <https://gist.github.com/99043447abf987d3b78800af8f0b4ab0>
- pure-maps <https://gist.github.com/9c83cc6bba1b721b6b552bbfa85218c7>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/mapbox-gl-native/default.nix:17:5:
```
   |
17 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/mapbox-gl-native/default.nix:22:5:
```
   |
22 |     (fetchpatch {
   |     ^
```
