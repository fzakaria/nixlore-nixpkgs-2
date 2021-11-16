From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: fix blkdeactive
Date: Tue, 16 Nov 2021 13:09:59 +0000
Message-ID: <123743.rc750256479@nixpkgs.nixlore.dev>
In-Reply-To: <123743.patch.a4dbe5c10c38@nixpkgs.nixlore.dev>
References: <123743@nixpkgs.nixlore.dev> <123743.patch.a4dbe5c10c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123743#discussion_r750256479
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20750,7 +20751,9 @@ in
>    mbpfan = callPackage ../os-specific/linux/mbpfan { };
>  
>    mdadm = mdadm4;
> -  mdadm4 = callPackage ../os-specific/linux/mdadm { };
> +  mdadm4 = callPackage ../os-specific/linux/mdadm {
> +    util-linux = util-linuxMinimal;

same
