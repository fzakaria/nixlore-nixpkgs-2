From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.django_3: init at 3
Date: Mon, 31 Aug 2020 14:58:39 +0000
Message-ID: <96604.rc480188160@nixpkgs.nixlore.dev>
In-Reply-To: <96604.rc479647716@nixpkgs.nixlore.dev>
References: <96604@nixpkgs.nixlore.dev> <96604.rc479647716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96604#discussion_r480188160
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

No, let's not add more attributes, and let's remove `lts`. `django` will then always point to `lts`. The latest version we can add like I did here, but without aliasing it.
