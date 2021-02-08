From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.4.4.6 -> 0.4.4.7
Date: Mon, 08 Feb 2021 09:14:43 +0000
Message-ID: <112374.c774995970@nixpkgs.nixlore.dev>
In-Reply-To: <112374@nixpkgs.nixlore.dev>
References: <112374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112374#issuecomment-774995970
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112374` at 56f76472 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built:

- onionshare <https://gist.github.com/36f3f1250c31700d9125653c289123da>
- onionshare-gui <https://gist.github.com/1c9f9cc16bc8398265298fd92018ad25>
- tor <https://gist.github.com/a1f1d49d45d7b52310359a7b463dcb39>
- torchat <https://gist.github.com/05ecd7ef07d17208268a081fa8d969a8>
- whirlpool-gui <https://gist.github.com/b0271f13e6dbb179402fb2749000edb2>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/security/tor/default.nix:46:15:
```
   |
46 |   patches = [ ./disable-monotonic-timer-tests.patch ];
   |               ^
```
