From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otc-auth: init at 2.0.3
Date: Thu, 24 Aug 2023 21:55:01 +0000
Message-ID: <251125.rc1304912634@nixpkgs.nixlore.dev>
In-Reply-To: <251125.patch.7baec19b10da@nixpkgs.nixlore.dev>
References: <251125@nixpkgs.nixlore.dev> <251125.patch.7baec19b10da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251125#discussion_r1304912634
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3330,6 +3330,8 @@ with pkgs;
>  
>    azure-storage-azcopy = callPackage ../development/tools/azcopy { };
>  
> +  otc-auth = callPackage ../tools/admin/otc-auth { };

Package names in pkgs/top-level should be sorted alphabetically
