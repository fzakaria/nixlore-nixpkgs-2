From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iac: init at 0.1.7
Date: Sat, 17 Jun 2023 09:34:31 +0000
Message-ID: <238131.rc1233010324@nixpkgs.nixlore.dev>
In-Reply-To: <238131.patch.507edf854314@nixpkgs.nixlore.dev>
References: <238131@nixpkgs.nixlore.dev> <238131.patch.507edf854314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238131#discussion_r1233010324
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -889,6 +889,8 @@ with pkgs;
>  
>    graph-easy = callPackage ../tools/graphics/graph-easy { };
>  
> +  iat = callPackage ../development/tools/iat { };

Please find a more appropriate category. We will reorganize this hierarchy at some point but we still try to keep it sorted.
