From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Tue, 02 Nov 2021 18:44:47 +0000
Message-ID: <144197.rc741373214@nixpkgs.nixlore.dev>
In-Reply-To: <144197.patch.6e4c52f19927@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev> <144197.patch.6e4c52f19927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#discussion_r741373214
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32253,10 +32253,11 @@ with pkgs;
> [...]
>      nix
>      nixStable
> +    nix_2_3
>      nix_2_4
>      nixUnstable;
>  
> -  nixStatic = pkgsStatic.nix;
> +  nixStatic = pkgsStatic.nix_2_3;

Is this required? nix 2.4 builds statically just fine here (`aarch64-linux`)
