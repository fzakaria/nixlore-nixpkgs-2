From: "kylehendricks" <kylehendricks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gasket: init at 1.0-18
Date: Sat, 01 Apr 2023 23:28:10 +0000
Message-ID: <224254.rc1155208539@nixpkgs.nixlore.dev>
In-Reply-To: <224254.rc1155193568@nixpkgs.nixlore.dev>
References: <224254@nixpkgs.nixlore.dev> <224254.rc1155193568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224254#discussion_r1155208539
X-GitHub-Login: kylehendricks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26204,6 +26204,10 @@ with pkgs;
>  
>    fwts = callPackage ../os-specific/linux/fwts { };
>  
> +  gasket = callPackage ../os-specific/linux/gasket {
> +    inherit (linuxPackages) kernel;
> +  };

I wasn't 100% sure where I was supposed to put this.  Is this supposed to go into a different file like `linux-kernels.nix`?
