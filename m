From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async-tkinter-loop: init at 0.8.1
Date: Sun, 04 Jun 2023 01:33:37 +0000
Message-ID: <235802.rc1216030114@nixpkgs.nixlore.dev>
In-Reply-To: <235802@nixpkgs.nixlore.dev>
References: <235802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235802#discussion_r1216030114
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/async-tkinker-loop/default.nix b/pkgs/development/python-modules/async-tkinker-loop/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    ./asyncio-built-in.patch
> +  ];
> +
> +  meta = with lib; {
> +    description = "Implementation of asynchronous mainloop for tkinter, the use of which allows using async handler functions";
> +    homepage = "https://github.com/insolor/async-tkinter-loop";
> +    license = licenses.mit;
> +    platforms = platforms.linux;

```suggestion
```
It seems that this library is os-independent.
