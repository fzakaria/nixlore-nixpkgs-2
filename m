From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adl: init at 3.0.1
Date: Wed, 06 Jul 2022 19:42:51 +0000
Message-ID: <179942.rc915195589@nixpkgs.nixlore.dev>
In-Reply-To: <179942.patch.a885d43d61a5@nixpkgs.nixlore.dev>
References: <179942@nixpkgs.nixlore.dev> <179942.patch.a885d43d61a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179942#discussion_r915195589
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1038,6 +1038,8 @@ with pkgs;
>      stdenv = gcc10StdenvCompat;
>    };
>  
> +  adl = callPackage ../applications/video/adl { };

`adl` should be added to the applications section, not tools. (search `### APPLICATIONS`)
