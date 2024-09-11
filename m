From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sasquatch: 4.4 -> 4.5.1-1
Date: Wed, 11 Sep 2024 18:12:36 +0000
Message-ID: <219169.rc1755275951@nixpkgs.nixlore.dev>
In-Reply-To: <219169.patch.17fb7dfa72b5@nixpkgs.nixlore.dev>
References: <219169@nixpkgs.nixlore.dev> <219169.patch.17fb7dfa72b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219169#discussion_r1755275951
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12301,7 +12301,7 @@ with pkgs;
>  
>    sanctity = callPackage ../tools/misc/sanctity { };
>  
> -  sasquatch = callPackage ../tools/filesystems/sasquatch { };
> +  sasquatch-v4be = callPackage ../by-name/sa/sasquatch/package.nix { bigEndian = true; };

@vlaci could you please maybe move this into `by-name/sa/sasquatch-v4be` as well ?
