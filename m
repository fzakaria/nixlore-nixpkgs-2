From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add python oscpy
Date: Sun, 26 Jun 2022 06:56:53 +0000
Message-ID: <178312.rc906766218@nixpkgs.nixlore.dev>
In-Reply-To: <178312.rc902083577@nixpkgs.nixlore.dev>
References: <178312@nixpkgs.nixlore.dev> <178312.rc902083577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178312#discussion_r906766218
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4260,6 +4260,8 @@ in {
>  
>    oscrypto = callPackage ../development/python-modules/oscrypto { };
>  
> +  oscpy = callPackage ../development/python-modules/oscpy { };

Thanks for linking the docs; I think the included cli utility doesn't really qualify as application (in the sense that `youtube-dl` does), I think it is meant as a quick debugging addon to the library. I don't think it makes sense to have it directly under `pkgs`.
