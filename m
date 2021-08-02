From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verifpal: 0.13.7 -> 0.26.0
Date: Mon, 02 Aug 2021 16:30:15 +0000
Message-ID: <132429.c891163859@nixpkgs.nixlore.dev>
In-Reply-To: <132429@nixpkgs.nixlore.dev>
References: <132429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132429#issuecomment-891163859
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132429` at 38dbbc8d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- verifpal

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/security/verifpal/default.nix:35:5:
```
   |
35 |     license = with lib.licenses; [ gpl3 ];
   |     ^
```
