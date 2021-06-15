From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Terraform cleanup
Date: Tue, 15 Jun 2021 09:53:41 +0000
Message-ID: <126919.rc651634457@nixpkgs.nixlore.dev>
In-Reply-To: <126919.patch.3919d7303074@nixpkgs.nixlore.dev>
References: <126919@nixpkgs.nixlore.dev> <126919.patch.3919d7303074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126919#discussion_r651634457
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31242,15 +31242,12 @@ in
>    termpdfpy = python3Packages.callPackage ../applications/misc/termpdf.py {};
>  
>    inherit (callPackage ../applications/networking/cluster/terraform { })
> -    terraform_0_12
> -    terraform_0_13
> -    terraform_0_14
> -    terraform_0_15

We just entirely drop them? In that case, we need to add a `throw` to the aliases, and add a changelog entry.
