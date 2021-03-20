From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yggdrasil: 0.3.15 -> 0.3.16
Date: Sat, 20 Mar 2021 01:13:25 +0000
Message-ID: <116995.c803214466@nixpkgs.nixlore.dev>
In-Reply-To: <116995@nixpkgs.nixlore.dev>
References: <116995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116995#issuecomment-803214466
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116995` at 002c5784 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- yggdrasil <https://gist.github.com/7001743498271f871e2506934082000c>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/yggdrasil/default.nix:38:5:
```
   |
38 |     license = licenses.lgpl3;
   |     ^
```
