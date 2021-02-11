From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffoscope: 163 -> 166
Date: Thu, 11 Feb 2021 17:25:00 +0000
Message-ID: <112794.c777658785@nixpkgs.nixlore.dev>
In-Reply-To: <112794@nixpkgs.nixlore.dev>
References: <112794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112794#issuecomment-777658785
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112794` at 363b42dc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- diffoscope <https://gist.github.com/d7bc047a92e8ca4fea1ffbf0793bbc76>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/diffoscope/default.nix:29:5:
```
   |
29 |     ./ignore_links.patch
   |     ^
```
