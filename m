From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async-tkinter-loop: init at 0.8.1
Date: Wed, 14 Jun 2023 15:39:36 +0000
Message-ID: <235802.rc1229827943@nixpkgs.nixlore.dev>
In-Reply-To: <235802.rc1216029045@nixpkgs.nixlore.dev>
References: <235802@nixpkgs.nixlore.dev> <235802.rc1216029045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235802#discussion_r1229827943
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/async-tkinker-loop/default.nix b/pkgs/development/python-modules/async-tkinker-loop/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  buildInputs = with python3.pkgs; [
> +    poetry-core
> +  ];
> +
> +  patches = [
> +    ./asyncio-built-in.patch
> +  ];

OK, the `pname` is wrong.
We should set `pname = "async-tkinter-loop";`
