From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colpack: refactor builder and build on darwin
Date: Tue, 17 Aug 2021 23:41:29 +0000
Message-ID: <134390.c900702006@nixpkgs.nixlore.dev>
In-Reply-To: <134390@nixpkgs.nixlore.dev>
References: <134390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134390#issuecomment-900702006
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134390` at 258ef732 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- colpack

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/science/math/colpack/default.nix:39:5:
```
   |
39 |     license = licenses.lgpl3;
   |     ^
```
