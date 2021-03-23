From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: 3002.5 -> 3002.6
Date: Tue, 23 Mar 2021 19:37:18 +0000
Message-ID: <117392.c805179143@nixpkgs.nixlore.dev>
In-Reply-To: <117392@nixpkgs.nixlore.dev>
References: <117392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117392#issuecomment-805179143
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117392` at 2ce3eff4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- pepper

  1 package built successfully:

- salt

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/admin/salt/default.nix:29:15:
```
   |
29 |   patches = [ ./fix-libcrypto-loading.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 117392` at 2ce3eff4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- pepper

  1 package built successfully:

- salt

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/admin/salt/default.nix:29:15:
```
   |
29 |   patches = [ ./fix-libcrypto-loading.patch ];
   |               ^
```
