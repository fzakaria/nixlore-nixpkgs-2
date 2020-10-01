From: "zekestephens" <zekestephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.py-sonic: init at 0.7.7
Date: Thu, 01 Oct 2020 23:29:53 +0000
Message-ID: <99219.rc498559760@nixpkgs.nixlore.dev>
In-Reply-To: <99219.rc498550502@nixpkgs.nixlore.dev>
References: <99219@nixpkgs.nixlore.dev> <99219.rc498550502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99219#discussion_r498559760
X-GitHub-Login: zekestephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5408,6 +5408,8 @@ in {
>  
>    pysolr = callPackage ../development/python-modules/pysolr { };
>  
> +  pysonic = callPackage ../development/python-modules/pysonic { };

You're right. Changed.
