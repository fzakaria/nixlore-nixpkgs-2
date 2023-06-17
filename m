From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iac: init at 0.1.7
Date: Sat, 17 Jun 2023 15:20:09 +0000
Message-ID: <238131.rc1233078112@nixpkgs.nixlore.dev>
In-Reply-To: <238131.rc1233010324@nixpkgs.nixlore.dev>
References: <238131@nixpkgs.nixlore.dev> <238131.rc1233010324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238131#discussion_r1233078112
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -889,6 +889,8 @@ with pkgs;
>  
>    graph-easy = callPackage ../tools/graphics/graph-easy { };
>  
> +  iat = callPackage ../development/tools/iat { };

Thank you, moved to `pkgs/tools/cd-dvd/`
