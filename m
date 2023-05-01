From: "cadkin" <cadkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clazy: init at 1.11
Date: Mon, 01 May 2023 23:22:42 +0000
Message-ID: <223254.rc1181962354@nixpkgs.nixlore.dev>
In-Reply-To: <223254.rc1181860742@nixpkgs.nixlore.dev>
References: <223254@nixpkgs.nixlore.dev> <223254.rc1181860742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223254#discussion_r1181962354
X-GitHub-Login: cadkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14419,6 +14419,10 @@ with pkgs;
>      inherit (llvmPackages_latest) clang;
>    };
>  
> +  clazy = callPackage ../development/tools/analysis/clazy {
> +    llvmPackages = llvmPackages_latest;

Ah, good catch. Didn't occur to me to check that.
