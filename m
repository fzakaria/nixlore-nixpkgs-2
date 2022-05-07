From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eksctl: 0.95.0 -> 0.96.0
Date: Sat, 07 May 2022 03:44:25 +0000
Message-ID: <171897.rc867297874@nixpkgs.nixlore.dev>
In-Reply-To: <171897.patch.20ec825c4492@nixpkgs.nixlore.dev>
References: <171897@nixpkgs.nixlore.dev> <171897.patch.20ec825c4492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171897#discussion_r867297874
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/eksctl/default.nix b/pkgs/tools/admin/eksctl/default.nix
> @@ -2,16 +2,16 @@
> [...]
> -    sha256 = "sha256-WAu2ghQAih+f1PdfflsroUOAV5Cs+hvECOyw34DRugU=";
> +    sha256 = "sha256-AmwkWFhoGRBWrEhRlTRLGRu79ayWceszZi2hgx388Eg=";
>    };
>  
> -  vendorSha256 = "sha256-zedhE9WWCktqYig+bI4v9bQhzSW8laClgTI2Gsrz+FM=";
> +  vendorSha256 = "sha256-akFclhx6c18u3z2oa6EvLd2NwkVCgJrYWv8Vbp1hZ9g=";
>  
>    doCheck = false;

Needs a comment about why they're disabled
