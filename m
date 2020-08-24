From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdragon: Init at 1.1.1
Date: Mon, 24 Aug 2020 14:31:34 +0000
Message-ID: <95925.rc475655762@nixpkgs.nixlore.dev>
In-Reply-To: <95925.rc475078214@nixpkgs.nixlore.dev>
References: <95925@nixpkgs.nixlore.dev> <95925.rc475078214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95925#discussion_r475655762
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26872,6 +26872,8 @@ in
>  
>    sift = callPackage ../tools/text/sift { };
>  
> +  xdragon = callPackage ../misc/xdragon { };

Me: "yeah, I can develop this package out-of-tree, what could possibly go wrong"
Also me:
