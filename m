From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxifier: init at 0.13.0
Date: Sun, 10 Sep 2023 09:20:04 +0000
Message-ID: <254328.rc1320730747@nixpkgs.nixlore.dev>
In-Reply-To: <254328.r1618783635@nixpkgs.nixlore.dev>
References: <254328@nixpkgs.nixlore.dev> <254328.r1618783635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254328#discussion_r1320730747
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13894,6 +13894,8 @@ with pkgs;
>  
>    tmuxp = callPackage ../tools/misc/tmuxp { };
>  
> +  tmuxifier = callPackage ../tools/misc/tmuxifier { };

Could you use the new `by-name` structure introduced in #237439 ?
