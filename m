From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remmina: 1.4.10 -> 1.4.12
Date: Tue, 09 Mar 2021 17:49:12 +0000
Message-ID: <115543.c794225880@nixpkgs.nixlore.dev>
In-Reply-To: <115543@nixpkgs.nixlore.dev>
References: <115543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115543#issuecomment-794225880
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115543` at 0728a47f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- remmina <https://gist.github.com/100b63d5c8b05a86fe4fb05482656d7b>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/remote/remmina/default.nix:54:5:
```
   |
54 |     license = licenses.gpl2;
   |     ^
```
