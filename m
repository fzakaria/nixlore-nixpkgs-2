From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chafa: 1.6.0 -> 1.6.1
Date: Fri, 04 Jun 2021 19:08:53 +0000
Message-ID: <125710.c854944042@nixpkgs.nixlore.dev>
In-Reply-To: <125710@nixpkgs.nixlore.dev>
References: <125710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125710#issuecomment-854944042
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125710` at 823cddb9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- chafa

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/misc/chafa/default.nix:31:15:
```
   |
31 |   patches = [ ./xmlcatalog_patch.patch ];
   |               ^
```
