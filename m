From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.zc_buildout_nix: 2.13.3 -> 2.13.4
Date: Fri, 12 Mar 2021 22:22:30 +0000
Message-ID: <116109.c797790109@nixpkgs.nixlore.dev>
In-Reply-To: <116109@nixpkgs.nixlore.dev>
References: <116109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116109#issuecomment-797790109
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116109` at 2fbf9bc7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.zc_buildout_nix <https://gist.github.com/e8782f29b6c1f501d6712e6b50f930bf>
- python39Packages.zc_buildout_nix <https://gist.github.com/3de895f882c9a31e6ff847b7a24436b1>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/buildout-nix/default.nix:12:15:
```
   |
12 |   patches = [ ./nix.patch ];
   |               ^
```
