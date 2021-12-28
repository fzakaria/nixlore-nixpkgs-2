From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quake: init 0.3.0
Date: Tue, 28 Dec 2021 02:26:13 +0000
Message-ID: <152339.rc775698406@nixpkgs.nixlore.dev>
In-Reply-To: <152339.rc775620133@nixpkgs.nixlore.dev>
References: <152339@nixpkgs.nixlore.dev> <152339.rc775620133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152339#discussion_r775698406
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1863,6 +1863,8 @@ with pkgs;
>  
>    passExtensions = recurseIntoAttrs pass.extensions;
>  
> +  quake = callPackage ../applications/misc/quake { };

It's not forbidden, but can cause a confusion https://repology.org/project/quake/versions
