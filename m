From: "AngryAnt" <AngryAnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async-tkinter-loop: init at 0.8.1
Date: Sun, 04 Jun 2023 13:40:51 +0000
Message-ID: <235802.rc1216711923@nixpkgs.nixlore.dev>
In-Reply-To: <235802.rc1216030556@nixpkgs.nixlore.dev>
References: <235802@nixpkgs.nixlore.dev> <235802.rc1216030556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235802#discussion_r1216711923
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/async-tkinker-loop/default.nix b/pkgs/development/python-modules/async-tkinker-loop/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    poetry-core
> +  ];
> +
> +  patches = [
> +    ./asyncio-built-in.patch
> +  ];
> +
> +  meta = with lib; {

Absolutely. Somehow only just learned of its existence today :)
