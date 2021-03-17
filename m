From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: source /etc/profile on wayland with zsh default shell
Date: Wed, 17 Mar 2021 18:08:53 +0000
Message-ID: <116647.c801299302@nixpkgs.nixlore.dev>
In-Reply-To: <116647@nixpkgs.nixlore.dev>
References: <116647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116647#issuecomment-801299302
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116647` at d31922bd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- libsForQt5.sddm <https://gist.github.com/ef24ce647be3f370ccad15bb3a587e58> (libsForQt515.sddm ,plasma5Packages.sddm)
- libsForQt512.sddm <https://gist.github.com/30708abdf0edd10c112f96353d4dd354>
- libsForQt514.sddm <https://gist.github.com/41f392c8c4f87934106e0bd18dfe535c>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/display-managers/sddm/default.nix:21:5:
```
   |
21 |     ./sddm-ignore-config-mtime.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/display-managers/sddm/default.nix:22:5:
```
   |
22 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 116647` at d31922bd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- libsForQt5.sddm <https://gist.github.com/330a9f8e8c4beb57589cacfc9b7b0717> (libsForQt515.sddm ,plasma5Packages.sddm)
- libsForQt512.sddm <https://gist.github.com/3404f5d60d9c5b0f57f01d7ee90a8e8e>
- libsForQt514.sddm <https://gist.github.com/2ae3414f0db2cd06cd3f5cadf11d6d69>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/display-managers/sddm/default.nix:21:5:
```
   |
21 |     ./sddm-ignore-config-mtime.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/display-managers/sddm/default.nix:22:5:
```
   |
22 |     (fetchpatch {
   |     ^
```
