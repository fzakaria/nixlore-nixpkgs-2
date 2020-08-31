From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.django_3: init at 3
Date: Mon, 31 Aug 2020 15:08:32 +0000
Message-ID: <96604.rc480194391@nixpkgs.nixlore.dev>
In-Reply-To: <96604.rc479647716@nixpkgs.nixlore.dev>
References: <96604@nixpkgs.nixlore.dev> <96604.rc479647716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96604#discussion_r480194391
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3750,12 +3750,14 @@ in {
>  
>    crayons = callPackage ../development/python-modules/crayons{ };
>  
> -  django = self.django_lts;
> +  django = self.django_3_1;

Updated this PR.
