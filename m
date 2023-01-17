From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry-plugin-up: init at 0.2.1
Date: Tue, 17 Jan 2023 12:53:19 +0000
Message-ID: <211231.rc1072171556@nixpkgs.nixlore.dev>
In-Reply-To: <211231.rc1072169519@nixpkgs.nixlore.dev>
References: <211231@nixpkgs.nixlore.dev> <211231.rc1072169519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211231#discussion_r1072171556
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16383,6 +16383,8 @@ with pkgs;
>  
>    poetry = callPackage ../tools/package-management/poetry { };
>  
> +  poetry-plugin-up = callPackage ../tools/package-management/poetry-plugin-up { };

Why? It's not going to be useful with any Python version but the one Poetry is built with.
