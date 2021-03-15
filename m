From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alttab: 1.5.0 -> 1.6.0
Date: Mon, 15 Mar 2021 09:18:38 +0000
Message-ID: <116390.c799255919@nixpkgs.nixlore.dev>
In-Reply-To: <116390@nixpkgs.nixlore.dev>
References: <116390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116390#issuecomment-799255919
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116390` at 44adea12 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- alttab <https://gist.github.com/abb7fb2de931e62df629005751be3c6b>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/X11/alttab/default.nix:41:5:
```
   |
41 |     license = licenses.gpl3;
   |     ^
```
