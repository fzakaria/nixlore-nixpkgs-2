From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcp9020cdw{lpr,-cupswrapper}: init at 1.1.2
Date: Mon, 06 Sep 2021 13:53:01 +0000
Message-ID: <136897.rc702918461@nixpkgs.nixlore.dev>
In-Reply-To: <136897.rc702901728@nixpkgs.nixlore.dev>
References: <136897@nixpkgs.nixlore.dev> <136897.rc702901728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136897#discussion_r702918461
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31428,6 +31428,8 @@ with pkgs;
>  
>    cups-bjnp = callPackage ../misc/cups/drivers/cups-bjnp { };
>  
> +  cups-brother-dcp9020cdw = pkgsi686Linux.callPackage ../misc/cups/drivers/brother-dcp9020cdw { };

Ok, I'll try to change that.
