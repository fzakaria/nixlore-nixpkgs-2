From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: pshendry -> polendri
Date: Sun, 28 Mar 2021 23:10:21 +0000
Message-ID: <117911.rc602947378@nixpkgs.nixlore.dev>
In-Reply-To: <117911.rc602936467@nixpkgs.nixlore.dev>
References: <117911@nixpkgs.nixlore.dev> <117911.rc602936467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117911#discussion_r602947378
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
> @@ -47,7 +47,7 @@ let
>          description = "Open Source Continuous File Synchronization";
>          changelog = "https://github.com/syncthing/syncthing/releases/tag/v${version}";
>          license = licenses.mpl20;
> -        maintainers = with maintainers; [ pshendry joko peterhoeg andrew-d ];
> +        maintainers = with maintainers; [ joko peterhoeg andrew-d ];

Would it be possible to do this in a separate commit, please? :)
