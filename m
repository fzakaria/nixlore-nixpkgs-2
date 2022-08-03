From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wasmedge: init at 0.10.1
Date: Wed, 03 Aug 2022 16:33:27 +0000
Message-ID: <184801.rc936909836@nixpkgs.nixlore.dev>
In-Reply-To: <184801.rc936874808@nixpkgs.nixlore.dev>
References: <184801@nixpkgs.nixlore.dev> <184801.rc936874808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184801#discussion_r936909836
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11689,6 +11689,8 @@ with pkgs;
>      nodejs = nodejs_latest;
>    };
>  
> +  wasmedge = callPackage ../development/tools/wasmedge { };

Thanks. Done.
