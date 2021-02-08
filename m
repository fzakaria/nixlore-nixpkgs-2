From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpie: 2.2.0 -> 2.4.0
Date: Mon, 08 Feb 2021 11:48:28 +0000
Message-ID: <112381.c775088766@nixpkgs.nixlore.dev>
In-Reply-To: <112381@nixpkgs.nixlore.dev>
References: <112381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112381#issuecomment-775088766
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112381` at 56b97d57 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- http-prompt <https://gist.github.com/92d2fee99c3860a3868a226c3869bc10>
- httpie <https://gist.github.com/d62f82d136d8ba221dbc8ce50a6b6ce6>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/networking/httpie/default.nix:15:5:
```
   |
15 |     ./strip-venv.patch
   |     ^
```
