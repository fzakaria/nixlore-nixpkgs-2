From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-doc: 0.5.0 -> 0.5.1
Date: Fri, 09 Jul 2021 16:31:33 +0000
Message-ID: <129712.c877309337@nixpkgs.nixlore.dev>
In-Reply-To: <129712@nixpkgs.nixlore.dev>
References: <129712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129712#issuecomment-877309337
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129712` at 29793d92 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- nix-doc

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/package-management/nix-doc/default.nix:25:5:
```
   |
25 |     license = licenses.lgpl3;
   |     ^
```
