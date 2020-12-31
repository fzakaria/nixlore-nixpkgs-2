From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_qtpbfimageplugin:_2.2_=E2=86=92_2.3?=
Date: Thu, 31 Dec 2020 20:23:42 +0000
Message-ID: <108075.c753098205@nixpkgs.nixlore.dev>
In-Reply-To: <108075@nixpkgs.nixlore.dev>
References: <108075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108075#issuecomment-753098205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108075` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt5.qtpbfimageplugin (libsForQt512.qtpbfimageplugin)

  2 packages built:

- libsForQt514.qtpbfimageplugin
- libsForQt515.qtpbfimageplugin
```
builder for '/nix/store/in0yygvy7m8djarsdal3527lq43irgdn-qtbase-5.12.9.drv' failed with exit code 1; last 10 log lines:
applying patch /nix/store/d8nj29wc99kwsj5qkhdihr956wkfd3jy-0001-qtbase-mkspecs-mac.patch
patching file mkspecs/common/mac.conf
patching file mkspecs/features/mac/default_post.prf
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file mkspecs/features/mac/default_post.prf.rej
patching file mkspecs/features/mac/default_pre.prf                                                                                                                                          patching file mkspecs/features/mac/sdk.mk
patching file mkspecs/features/mac/sdk.prf
```
