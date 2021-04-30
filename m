From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] backblaze-b2: 2.1.0 -> 2.4.0
Date: Fri, 30 Apr 2021 12:51:05 +0000
Message-ID: <121250.rc623852301@nixpkgs.nixlore.dev>
In-Reply-To: <121250.rc623795515@nixpkgs.nixlore.dev>
References: <121250@nixpkgs.nixlore.dev> <121250.rc623795515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121250#discussion_r623852301
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1688,7 +1688,9 @@ in
>  
>    b3sum = callPackage ../tools/security/b3sum {};
>  
> -  backblaze-b2 = callPackage ../development/tools/backblaze-b2 { };
> +  backblaze-b2 = callPackage ../development/tools/backblaze-b2 {
> +    setuptools_scm = python3Packages.callPackage ../development/python-modules/setuptools_scm/2.nix { };

You're right. Fixed
