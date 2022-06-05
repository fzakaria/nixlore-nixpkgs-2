From: "helium18" <helium18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grapejuice: 4.10.2 -> 5.1.1
Date: Sun, 05 Jun 2022 15:37:50 +0000
Message-ID: <176384.rc889705321@nixpkgs.nixlore.dev>
In-Reply-To: <176384.rc889705123@nixpkgs.nixlore.dev>
References: <176384@nixpkgs.nixlore.dev> <176384.rc889705123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176384#discussion_r889705321
X-GitHub-Login: helium18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/grapejuice/default.nix b/pkgs/games/grapejuice/default.nix
> @@ -87,9 +116,10 @@ python3Packages.buildPythonApplication rec  {
> [...]
> +    description = "Simple Wine+Roblox management tool";
>      license = licenses.gpl3Plus;
>      platforms = platforms.linux;
> -    maintainers = with maintainers; [ artturin ];
> +    maintainers = with maintainers; [ artturin helium ];
>    };
>  }
> +

I use https://editorconfig.org/ with vim. Not sure how it missed that. I'll fix it :+1:
