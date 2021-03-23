From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] salt: 3001.6 -> 3001.7
Date: Tue, 23 Mar 2021 19:35:52 +0000
Message-ID: <117393.c805178263@nixpkgs.nixlore.dev>
In-Reply-To: <117393@nixpkgs.nixlore.dev>
References: <117393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117393#issuecomment-805178263
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117393` at 79d0fa49 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 117393` at 79d0fa49 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
