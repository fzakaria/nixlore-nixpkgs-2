From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rare: init at 1.8.8
Date: Sat, 13 Nov 2021 01:43:51 +0000
Message-ID: <145637.rc748665185@nixpkgs.nixlore.dev>
In-Reply-To: <145637.patch.14b8c98e78eb@nixpkgs.nixlore.dev>
References: <145637@nixpkgs.nixlore.dev> <145637.patch.14b8c98e78eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145637#discussion_r748665185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rare/default.nix b/pkgs/games/rare/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +      genericName = "Rare (Epic Games Launcher Open Source Alternative)";
> +    })
> +  ];
> +
> +  dontWrapQtApps = true;
> +
> +  preBuild = ''
> +    # Solves "PermissionError: [Errno 13] Permission denied: '/homeless-shelter'"

What tries to write there? that is more important.
