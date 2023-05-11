From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-rest-swagger: init at 2.2.0
Date: Thu, 11 May 2023 07:29:43 +0000
Message-ID: <230886.rc1190747749@nixpkgs.nixlore.dev>
In-Reply-To: <230886.patch.747eed952f7b@nixpkgs.nixlore.dev>
References: <230886@nixpkgs.nixlore.dev> <230886.patch.747eed952f7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230886#discussion_r1190747749
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7368,6 +7370,8 @@ self: super: with self; {
>  
>    openaiauth = callPackage ../development/python-modules/openaiauth { };
>  
> +  openapi-codec = callPackage ../development/python-modules/openapi-codec { };

This change should belong into the other commit
