From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ser2net: 4.3.2 -> 4.3.3
Date: Tue, 09 Mar 2021 14:12:40 +0000
Message-ID: <115522.c793950731@nixpkgs.nixlore.dev>
In-Reply-To: <115522@nixpkgs.nixlore.dev>
References: <115522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115522#issuecomment-793950731
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115522` at b5d4baa0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ser2net <https://gist.github.com/97266794c1f493ad5f892463447a09fd>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/ser2net/default.nix:35:5:
```
   |
35 |     license = licenses.gpl2;
   |     ^
```
