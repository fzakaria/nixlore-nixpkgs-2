From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solanum: remove obsolete BANDB settings/patches
Date: Mon, 24 May 2021 14:56:12 +0000
Message-ID: <124263.c847098144@nixpkgs.nixlore.dev>
In-Reply-To: <124263@nixpkgs.nixlore.dev>
References: <124263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124263#issuecomment-847098144
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124263` at 8eb5701a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- solanum

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/irc/solanum/default.nix:25:5:
```
   |
25 |     ./dont-create-logdir.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 124263` at 8eb5701a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- solanum
