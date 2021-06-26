From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: 3003 -> 3003.1
Date: Sat, 26 Jun 2021 07:27:25 +0000
Message-ID: <128131.c868962003@nixpkgs.nixlore.dev>
In-Reply-To: <128131@nixpkgs.nixlore.dev>
References: <128131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128131#issuecomment-868962003
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128131` at c0b46c6b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- pepper

  1 package built successfully:

- salt

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/admin/salt/default.nix:29:15:
```
   |
29 |   patches = [ ./fix-libcrypto-loading.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 128131` at c0b46c6b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- pepper

  1 package built successfully:

- salt

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/admin/salt/default.nix:29:15:
```
   |
29 |   patches = [ ./fix-libcrypto-loading.patch ];
   |               ^
```
