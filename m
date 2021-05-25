From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plocate: init at 1.1.7
Date: Tue, 25 May 2021 13:50:33 +0000
Message-ID: <124259.rc638807301@nixpkgs.nixlore.dev>
In-Reply-To: <124259.rc638043415@nixpkgs.nixlore.dev>
References: <124259@nixpkgs.nixlore.dev> <124259.rc638043415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124259#discussion_r638807301
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25356,6 +25356,8 @@ in
>  
>    mlocate = callPackage ../tools/misc/mlocate { };
>  
> +  plocate = callPackage ../tools/misc/plocate { };

While lines around the current `mlocate` entry are sorted, you don't need to go much further down for it to no longer be the case.
