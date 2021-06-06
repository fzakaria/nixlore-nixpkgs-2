From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.selectors34: drop
Date: Sun, 06 Jun 2021 20:55:24 +0000
Message-ID: <124897.rc646186348@nixpkgs.nixlore.dev>
In-Reply-To: <124897.rc642867605@nixpkgs.nixlore.dev>
References: <124897@nixpkgs.nixlore.dev> <124897.rc642867605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124897#discussion_r646186348
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7535,8 +7535,6 @@ in {
>  
>    selectors2 = callPackage ../development/python-modules/selectors2 { };
>  
> -  selectors34 = callPackage ../development/python-modules/selectors34 { };

@SuperSandro2000 I'm not sure what should be aliased here.. Selectors2 is a different project and also archived.
