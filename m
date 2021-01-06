From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tumpa: init at 0.1.1
Date: Wed, 06 Jan 2021 10:45:56 +0000
Message-ID: <108522.rc552501168@nixpkgs.nixlore.dev>
In-Reply-To: <108522.patch.d80b8a450493@nixpkgs.nixlore.dev>
References: <108522@nixpkgs.nixlore.dev> <108522.patch.d80b8a450493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108522#discussion_r552501168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3180,6 +3180,8 @@ in {
>  
>    joblib = callPackage ../development/python-modules/joblib { };
>  
> +  johnnycanencrypt = disabledIf (!pythonAtLeast "3.7") (callPackage ../development/python-modules/johnnycanencrypt { });

Please use disabled in the package.
