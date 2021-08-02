From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme-sh: 2.9.0 -> 3.0.0
Date: Mon, 02 Aug 2021 09:55:05 +0000
Message-ID: <132396.c890891289@nixpkgs.nixlore.dev>
In-Reply-To: <132396@nixpkgs.nixlore.dev>
References: <132396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132396#issuecomment-890891289
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132396` at 48642977 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- acme-sh

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/admin/acme.sh/default.nix:41:5:
```
   |
41 |     license = licenses.gpl3;
   |     ^
```
