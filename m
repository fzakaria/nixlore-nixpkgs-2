From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 1.13.1 -> 1.14.0
Date: Sat, 06 Mar 2021 17:37:40 +0000
Message-ID: <115274.c791996191@nixpkgs.nixlore.dev>
In-Reply-To: <115274@nixpkgs.nixlore.dev>
References: <115274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115274#issuecomment-791996191
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115274` at e773a76d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- syncthing-gtk

  5 packages built:

- qsyncthingtray <https://gist.github.com/fd1fd97f01fdf2f8d212bec1d62e1a9f>
- syncthing <https://gist.github.com/5bbd45a37d7a2b1b48d37f10a2d7f333>
- syncthing-cli <https://gist.github.com/9da89ee363c2e82133f3e9b30a0955f4>
- syncthing-discovery <https://gist.github.com/cecf5a7569d52eaa03bdcba30c333f93>
- syncthing-relay <https://gist.github.com/9a801b1309d086b7de30998820f59618>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/syncthing/default.nix:21:9:
```
   |
21 |         ./add-stcli-target.patch
   |         ^
```
