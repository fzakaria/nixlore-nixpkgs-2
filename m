From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yad: 8.0 -> 9.0
Date: Mon, 15 Mar 2021 20:39:13 +0000
Message-ID: <116467.c799735608@nixpkgs.nixlore.dev>
In-Reply-To: <116467@nixpkgs.nixlore.dev>
References: <116467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116467#issuecomment-799735608
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116467` at 1111ebc4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- yad <https://gist.github.com/12715b0093f0a97c7b91d3e96b9bb23a>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/yad/default.nix:46:5:
```
   |
46 |     license = licenses.gpl3;
   |     ^
```
