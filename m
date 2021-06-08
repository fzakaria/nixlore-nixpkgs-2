From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eid-mw: 5.0.21 -> 5.0.23
Date: Tue, 08 Jun 2021 07:45:28 +0000
Message-ID: <126169.c856539419@nixpkgs.nixlore.dev>
In-Reply-To: <126169@nixpkgs.nixlore.dev>
References: <126169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126169#issuecomment-856539419
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126169` at 45096ecf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- eid-mw

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/security/eid-mw/default.nix:75:5:
```
   |
75 |     license = licenses.lgpl3;
   |     ^
```
