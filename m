From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openhantek6022: 3.2.3 -> 3.2.4
Date: Mon, 16 Aug 2021 19:16:11 +0000
Message-ID: <134233.c899756011@nixpkgs.nixlore.dev>
In-Reply-To: <134233@nixpkgs.nixlore.dev>
References: <134233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134233#issuecomment-899756011
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134233` at 4ae18a72 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- openhantek6022

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/science/electronics/openhantek6022/default.nix:27:5:
```
   |
27 |     license = licenses.gpl3;
   |     ^
```
