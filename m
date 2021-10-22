From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages: removes Python2 broken packages
Date: Fri, 22 Oct 2021 18:56:41 +0000
Message-ID: <141794.rc734776968@nixpkgs.nixlore.dev>
In-Reply-To: <141794.rc734774845@nixpkgs.nixlore.dev>
References: <141794@nixpkgs.nixlore.dev> <141794.rc734774845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141794#discussion_r734776968
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29642,8 +29583,6 @@ with pkgs;
>  
>    digikam = libsForQt5.callPackage ../applications/graphics/digikam {};
>  
> -  displaycal = callPackage ../applications/graphics/displaycal {};

Thanks for pointing out. Will fix. (But I did re-add it. It might have got reversed on some other change.)
