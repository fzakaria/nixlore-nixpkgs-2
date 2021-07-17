From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshuttle: 1.0.3 -> 1.0.5
Date: Sat, 17 Jul 2021 19:49:47 +0000
Message-ID: <130474.c881951266@nixpkgs.nixlore.dev>
In-Reply-To: <130474@nixpkgs.nixlore.dev>
References: <130474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130474#issuecomment-881951266
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130474` at 38bbc8e5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- sshuttle
- telepresence

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/security/sshuttle/default.nix:20:15:
```
   |
20 |   patches = [ ./sudo.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 130474` at 38bbc8e5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- sshuttle
- telepresence

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/security/sshuttle/default.nix:20:15:
```
   |
20 |   patches = [ ./sudo.patch ];
   |               ^
```
