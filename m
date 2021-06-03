From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemrb: 0.8.7 -> 0.8.8
Date: Thu, 03 Jun 2021 18:22:26 +0000
Message-ID: <125534.c854082674@nixpkgs.nixlore.dev>
In-Reply-To: <125534@nixpkgs.nixlore.dev>
References: <125534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125534#issuecomment-854082674
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125534` at 9d92543c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gemrb

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/gemrb/default.nix:39:5:
```
   |
39 |     license = licenses.gpl2;
   |     ^
```
