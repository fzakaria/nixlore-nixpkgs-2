From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipcat: 0.4.19 -> 0.5.0
Date: Mon, 08 Feb 2021 13:54:35 +0000
Message-ID: <112397.c775166589@nixpkgs.nixlore.dev>
In-Reply-To: <112397@nixpkgs.nixlore.dev>
References: <112397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112397#issuecomment-775166589
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112397` at 54a293f1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- clipcat <https://gist.github.com/1f71dd47c40617c455b4044b8a1fd84b>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/clipcat/default.nix:49:5:
```
   |
49 |     license = licenses.gpl3;
   |     ^
```
