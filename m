From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libchipcard: 5.0.4 -> 5.1.6
Date: Tue, 21 Sep 2021 14:59:42 +0000
Message-ID: <138791.c924073287@nixpkgs.nixlore.dev>
In-Reply-To: <138791@nixpkgs.nixlore.dev>
References: <138791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138791#issuecomment-924073287
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, hence the missing tick on the corresponding checkbox.

Ah, damn... I can't test this because I don't have access to my card reader right now.

> Also it appears that `aqbanking` is not pulling in `libchipcard`.

It's pulled in via the [plugin search path](https://github.com/NixOS/nixpkgs/blob/a0e89960f5cb60c72ecd29a91bda4527ad2f53f8/pkgs/development/libraries/aqbanking/gwenhywfar.nix#L7-L10), which is not ideal and nowadays I'd probably would do something like `drv.withPlugins ...`.
