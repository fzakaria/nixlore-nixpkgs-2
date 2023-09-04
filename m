From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] spyder: 5.4.2 -> 5.4.5
Date: Mon, 04 Sep 2023 03:35:54 +0000
Message-ID: <247752.rc1314406078@nixpkgs.nixlore.dev>
In-Reply-To: <247752.rc1313643116@nixpkgs.nixlore.dev>
References: <247752@nixpkgs.nixlore.dev> <247752.rc1313643116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247752#discussion_r1314406078
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spyder/default.nix b/pkgs/development/python-modules/spyder/default.nix
> @@ -99,6 +92,7 @@ buildPythonPackage rec {
>      textdistance
>      three-merge
>      watchdog
> +    yapf

What's `lilv`?
It seems that `yapf` is already included in `python-lsp-server.optional-dependencies.all`.
