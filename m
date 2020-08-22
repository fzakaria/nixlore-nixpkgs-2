From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdragon: Init at 1.1.1
Date: Sat, 22 Aug 2020 10:50:35 +0000
Message-ID: <95925.rc475078214@nixpkgs.nixlore.dev>
In-Reply-To: <95925.patch.8f729e53bc09@nixpkgs.nixlore.dev>
References: <95925@nixpkgs.nixlore.dev> <95925.patch.8f729e53bc09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95925#discussion_r475078214
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26872,6 +26872,8 @@ in
>  
>    sift = callPackage ../tools/text/sift { };
>  
> +  xdragon = callPackage ../misc/xdragon { };

should be ../applications/misc/xdragon (thats what causes the ofborg error)
