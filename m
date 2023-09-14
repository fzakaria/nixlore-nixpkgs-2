From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djent: init at 1.0
Date: Thu, 14 Sep 2023 11:12:25 +0000
Message-ID: <245719.rc1325791184@nixpkgs.nixlore.dev>
In-Reply-To: <245719.rc1325602404@nixpkgs.nixlore.dev>
References: <245719@nixpkgs.nixlore.dev> <245719.rc1325602404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245719#discussion_r1325791184
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40373,6 +40373,8 @@ with pkgs;
>  
>    djenrandom = callPackage ../tools/misc/djenrandom { };
>  
> +  djent = callPackage ../by-name/dj/djent/package.nix { };

I have now removed the line. Thanks for the advice.
