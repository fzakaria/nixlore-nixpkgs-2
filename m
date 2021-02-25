From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jupp: 39 -> 40
Date: Thu, 25 Feb 2021 12:13:38 +0000
Message-ID: <114350.c785851964@nixpkgs.nixlore.dev>
In-Reply-To: <114350@nixpkgs.nixlore.dev>
References: <114350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114350#issuecomment-785851964
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114350` at 1a8d22b4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- jupp <https://gist.github.com/c56d3abe43ac80ba37b8c0ee2fc2fabc>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl1` is a deprecated license, check if project uses `gpl1Plus` or `gpl1Only` and change `meta.license` accordingly.

Near pkgs/applications/editors/jupp/default.nix:48:5:
```
   |
48 |     license = licenses.gpl1;
   |     ^
```
--------

Result of `nixpkgs-review pr 114350` at 1a8d22b4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- jupp <https://gist.github.com/f6105336237a8e2fdab6577d82e64c23>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl1` is a deprecated license, check if project uses `gpl1Plus` or `gpl1Only` and change `meta.license` accordingly.

Near pkgs/applications/editors/jupp/default.nix:48:5:
```
   |
48 |     license = licenses.gpl1;
   |     ^
```
