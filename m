From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Bibata cursors update at 2021-12-07
Date: Tue, 07 Dec 2021 21:58:58 +0000
Message-ID: <149456.rc764393620@nixpkgs.nixlore.dev>
In-Reply-To: <149456.patch.0a0749e8e76c@nixpkgs.nixlore.dev>
References: <149456@nixpkgs.nixlore.dev> <149456.patch.0a0749e8e76c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149456#discussion_r764393620
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33859,4 +33859,6 @@ with pkgs;
>    };
>  
>    zthrottle = callPackage ../tools/misc/zthrottle { };
> +
> +  clickgen = with python3Packages; toPythonApplication clickgen;

Please put this in alphabetic order.
