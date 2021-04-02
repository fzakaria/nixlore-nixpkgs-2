From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: 3002.6 -> 3003
Date: Fri, 02 Apr 2021 13:14:22 +0000
Message-ID: <118316.c812524003@nixpkgs.nixlore.dev>
In-Reply-To: <118316@nixpkgs.nixlore.dev>
References: <118316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118316#issuecomment-812524003
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118316` at 3267661f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 118316` at 3267661f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
