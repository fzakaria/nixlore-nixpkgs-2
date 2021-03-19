From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsproxy: 0.35.5 -> 0.36.0
Date: Fri, 19 Mar 2021 14:27:15 +0000
Message-ID: <116843.c802872637@nixpkgs.nixlore.dev>
In-Reply-To: <116843@nixpkgs.nixlore.dev>
References: <116843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116843#issuecomment-802872637
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116843` at f8f128ca run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dnsproxy <https://gist.github.com/3602686a4597f2e14571311bf4bea1a3>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/dnsproxy/default.nix:21:5:
```
   |
21 |     license = licenses.gpl3;
   |     ^
```
