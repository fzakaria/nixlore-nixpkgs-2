From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkdocs: use toPythonApplication
Date: Fri, 27 Aug 2021 16:17:55 +0000
Message-ID: <135895.rc697564977@nixpkgs.nixlore.dev>
In-Reply-To: <135895.patch.723ab51f79ce@nixpkgs.nixlore.dev>
References: <135895@nixpkgs.nixlore.dev> <135895.patch.723ab51f79ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135895#discussion_r697564977
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4554,6 +4554,8 @@ in {
>  
>    mixpanel = callPackage ../development/python-modules/mixpanel { };
>  
> +  mkdocs = callPackage ../development/tools/documentation/mkdocs { };

should probably be moved to `../development/python-modules/mixpanel` if it's going to be in the python package set
