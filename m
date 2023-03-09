From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dooit: init at 1.0.1
Date: Thu, 09 Mar 2023 13:48:06 +0000
Message-ID: <219987.rc1131055557@nixpkgs.nixlore.dev>
In-Reply-To: <219987.patch.9ee646eec758@nixpkgs.nixlore.dev>
References: <219987@nixpkgs.nixlore.dev> <219987.patch.9ee646eec758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219987#discussion_r1131055557
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10253,6 +10253,8 @@ with pkgs;
>  
>    kb = callPackage ../tools/misc/kb { };
>  
> +  dooit = callPackage ../tools/misc/dooit { };

This file should be alphabetically ordered.
