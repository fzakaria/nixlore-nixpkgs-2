From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tumpa: init at 0.1.1
Date: Wed, 06 Jan 2021 10:46:05 +0000
Message-ID: <108522.rc552501268@nixpkgs.nixlore.dev>
In-Reply-To: <108522.patch.d80b8a450493@nixpkgs.nixlore.dev>
References: <108522@nixpkgs.nixlore.dev> <108522.patch.d80b8a450493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108522#discussion_r552501268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7556,6 +7558,8 @@ in {
>  
>    tubeup = callPackage ../development/python-modules/tubeup { };
>  
> +  tumpa = disabledIf (!pythonAtLeast "3.7") (callPackage ../development/python-modules/tumpa { });

Please use disabled in the package. Also there is pythonOlder.
