From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legendary-gl: init at 0.0.14
Date: Sat, 30 May 2020 19:28:15 +0000
Message-ID: <89142.rc432880702@nixpkgs.nixlore.dev>
In-Reply-To: <89142.rc432879214@nixpkgs.nixlore.dev>
References: <89142@nixpkgs.nixlore.dev> <89142.rc432879214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89142#discussion_r432880702
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23755,6 +23755,8 @@ in
>  
>    leela-zero = libsForQt5.callPackage ../games/leela-zero { };
>  
> +  legendary-gl = callPackage ../games/legendary-gl { };

Thanks :)
