From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash_5: don't rely on patch timestamps in build
Date: Mon, 22 Mar 2021 11:49:22 +0000
Message-ID: <117210.c804002261@nixpkgs.nixlore.dev>
In-Reply-To: <117210@nixpkgs.nixlore.dev>
References: <117210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117210#issuecomment-804002261
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117210` at 078c2a73 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- bashInteractive_5
- bash_5

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/shells/bash/5.1.nix:51:10:
```
   |
51 |     ++ [ ./pgrp-pipe-5.1.patch ];
   |          ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/zb8qc1b38rh2krkq6v0bnmpwsj4g21l3-bash-4.4-p23/bin/bash' doesn't match anything in file '/nix/store/25sngxlgf8dc2agg615ikczqmp2qi5zl-bash-interactive-5.1-p4/bin/bashbug'
Near pkgs/shells/bash/5.1.nix:107:0:
```
    |
107 |     description =
    | ^
```
--------

Result of `nixpkgs-review pr 117210` at 078c2a73 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- bashInteractive_5
- bash_5

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/shells/bash/5.1.nix:51:10:
```
   |
51 |     ++ [ ./pgrp-pipe-5.1.patch ];
   |          ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/w65ydq10abi813fi7d5j7afdcrxj3aqq-bash-4.4-p23/bin/bash' doesn't match anything in file '/nix/store/wrvffm72j8psynb0vrhn9zqv1l882i98-bash-interactive-5.1-p4/bin/bashbug'
Near pkgs/shells/bash/5.1.nix:107:0:
```
    |
107 |     description =
    | ^
```
