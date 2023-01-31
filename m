From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages_8_16.coq-lsp: init at 0.1.6+8.16
Date: Tue, 31 Jan 2023 11:02:30 +0000
Message-ID: <213397.rc1091770635@nixpkgs.nixlore.dev>
In-Reply-To: <213397.r1276952847@nixpkgs.nixlore.dev>
References: <213397@nixpkgs.nixlore.dev> <213397.r1276952847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213397#discussion_r1091770635
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16900,6 +16900,8 @@ with pkgs;
>      llvmPackages = llvmPackages_latest;
>    };
>  
> +  coq-lsp = callPackage ../development/tools/language-servers/coq-lsp { };

Should be in `coq-packages.nix` instead due to the dependency on a version of Coq.
