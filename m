From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add libopenraw
Date: Sun, 08 Oct 2023 19:03:57 +0000
Message-ID: <259790.rc1349762235@nixpkgs.nixlore.dev>
In-Reply-To: <259790.patch.efcd1d6e99e4@nixpkgs.nixlore.dev>
References: <259790@nixpkgs.nixlore.dev> <259790.patch.efcd1d6e99e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259790#discussion_r1349762235
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23506,6 +23506,8 @@ with pkgs;
>  
>    libopenglrecorder = callPackage ../development/libraries/libopenglrecorder { };
>  
> +  libopenraw = callPackage ../development/libraries/libopenraw { };

In addition to the other comments, can you use the new by-name structure here https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#readme ?
