From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tradingview: init at 2.6.1
Date: Tue, 10 Oct 2023 04:43:17 +0000
Message-ID: <260133.rc1351436791@nixpkgs.nixlore.dev>
In-Reply-To: <260133.r1666134767@nixpkgs.nixlore.dev>
References: <260133@nixpkgs.nixlore.dev> <260133.r1666134767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260133#discussion_r1351436791
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -42344,4 +42344,6 @@ with pkgs;
>    ssl-proxy = callPackage ../tools/networking/ssl-proxy { };
>  
>    code-maat = callPackage ../development/tools/code-maat {};
> +
> +  tradingview = callPackage ../development/tools/tradingview {  };

non-blocking: you could consider adding this to `pkgs/by-name instead`

see: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md
