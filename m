From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcs: 4.8.0 -> 5.15.0
Date: Sun, 07 Jan 2024 21:40:53 +0000
Message-ID: <252772.rc1444077511@nixpkgs.nixlore.dev>
In-Reply-To: <252772@nixpkgs.nixlore.dev>
References: <252772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252772#discussion_r1444077511
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -38035,7 +38035,7 @@ with pkgs;
>  
>    gav = callPackage ../games/gav { };
>  
> -  gcs = callPackage ../games/gcs { };
> +  gcs = callPackage ../games/gcs { go = go_1_21; };

pass `buildGoModule = buildGoModule121` this is more consistent with how go version changes are usually handled
