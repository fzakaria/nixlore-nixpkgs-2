From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] engage: init at 0.1.2
Date: Wed, 22 Feb 2023 01:16:00 +0000
Message-ID: <217439.rc1113727038@nixpkgs.nixlore.dev>
In-Reply-To: <217439.patch.e1ed95404d85@nixpkgs.nixlore.dev>
References: <217439@nixpkgs.nixlore.dev> <217439.patch.e1ed95404d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217439#discussion_r1113727038
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4550,6 +4550,8 @@ with pkgs;
>  
>    enca = callPackage ../tools/text/enca { };
>  
> +  engage = callPackage ../development/tools/engage { };

This is not restricted to development. I believe it should be put on `tools/misc`.
