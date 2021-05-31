From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkstyle: 8.42 -> 8.43
Date: Mon, 31 May 2021 02:24:10 +0000
Message-ID: <125022.c851123017@nixpkgs.nixlore.dev>
In-Reply-To: <125022@nixpkgs.nixlore.dev>
References: <125022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125022#issuecomment-851123017
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125022` at dfd426ae run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- checkstyle

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/tools/analysis/checkstyle/default.nix:33:5:
```
   |
33 |     license = licenses.lgpl21;
   |     ^
```
--------

Result of `nixpkgs-review pr 125022` at dfd426ae run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- checkstyle
