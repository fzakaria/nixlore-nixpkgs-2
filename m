From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deluge: shut up ngettext error on webui start
Date: Thu, 04 Mar 2021 08:59:48 +0000
Message-ID: <115055.c790449336@nixpkgs.nixlore.dev>
In-Reply-To: <115055@nixpkgs.nixlore.dev>
References: <115055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115055#issuecomment-790449336
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115055` at 566f173d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- deluge <https://gist.github.com/02e7e6974d8537dcf8d8d3a8350a5565> (deluge-2_x)

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/p2p/deluge/default.nix:24:5:
```
   |
24 |     (fetchpatch {
   |     ^
```
