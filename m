From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goocanvas3: init at 3.0.0
Date: Tue, 03 Aug 2021 23:19:28 +0000
Message-ID: <132556.c892228946@nixpkgs.nixlore.dev>
In-Reply-To: <132556@nixpkgs.nixlore.dev>
References: <132556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132556#issuecomment-892228946
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132556` at 02bfe155 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- goocanvas3

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/goocanvas/3.x.nix:44:5:
```
   |
44 |     license = licenses.lgpl2;
   |     ^
```
