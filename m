From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notcurses: 2.3.8 -> 2.4.0
Date: Mon, 20 Sep 2021 08:19:41 +0000
Message-ID: <133203.rc711961295@nixpkgs.nixlore.dev>
In-Reply-To: <133203.patch.173a24fc5c9d@nixpkgs.nixlore.dev>
References: <133203@nixpkgs.nixlore.dev> <133203.patch.173a24fc5c9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133203#discussion_r711961295
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/notcurses/default.nix b/pkgs/development/libraries/notcurses/default.nix
> @@ -13,20 +14,20 @@
> [...]
>    };
>  
>    outputs = [ "out" "dev" ];
>  
>    nativeBuildInputs = [ cmake pkg-config pandoc ];
>  
> -  buildInputs = [ libunistring ncurses readline ]
> +  buildInputs = [ libunistring ncurses readline zlib ]

I took the liberty to force push a fix.
