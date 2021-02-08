From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.4.4.6 -> 0.4.4.7
Date: Mon, 08 Feb 2021 08:58:53 +0000
Message-ID: <112374.c774985921@nixpkgs.nixlore.dev>
In-Reply-To: <112374@nixpkgs.nixlore.dev>
References: <112374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112374#issuecomment-774985921
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112374` at 56f76472 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- tor <https://gist.github.com/b77acbb6ef1242e2e36a98755b6b9bb5>
- torchat <https://gist.github.com/d85fc7487a10113db0978eed13b0afde>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/security/tor/default.nix:46:15:
```
   |
46 |   patches = [ ./disable-monotonic-timer-tests.patch ];
   |               ^
```
