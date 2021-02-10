From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpxsee: 8.3 -> 8.5
Date: Wed, 10 Feb 2021 09:51:18 +0000
Message-ID: <112635.c776586587@nixpkgs.nixlore.dev>
In-Reply-To: <112635@nixpkgs.nixlore.dev>
References: <112635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112635#issuecomment-776586587
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112635` at 488be8ae run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gpxsee <https://gist.github.com/aaeea5398a2e83459759901eea642622>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

`patches` should be a list.
Near pkgs/applications/misc/gpxsee/default.nix:14:3:
```
   |
14 |   patches = (substituteAll {
   |   ^
```
