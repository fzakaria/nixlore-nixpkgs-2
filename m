From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gensio: 2.2.3 -> 2.2.4
Date: Sun, 07 Feb 2021 07:21:27 +0000
Message-ID: <112265.c774625922@nixpkgs.nixlore.dev>
In-Reply-To: <112265@nixpkgs.nixlore.dev>
References: <112265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112265#issuecomment-774625922
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112265` at 6ba66bc3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- gensio <https://gist.github.com/d80e0021fa9c5f07437db1d90873efea>
- ser2net <https://gist.github.com/35d7a5ffa567edea87dc9cccb42965f1>

  2 warnings produced:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/gensio/default.nix:35:5:
```
   |
35 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/ser2net/default.nix:35:5:
```
   |
35 |     license = licenses.gpl2;
   |     ^
```
