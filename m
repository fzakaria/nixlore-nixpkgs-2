From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/69] pythonPackages.google*: Cleanups, updates, fix dependencies
Date: Wed, 06 Jan 2021 02:37:03 +0000
Message-ID: <108536.rc552331765@nixpkgs.nixlore.dev>
In-Reply-To: <108536.patch.ac391fdc0bad@nixpkgs.nixlore.dev>
References: <108536@nixpkgs.nixlore.dev> <108536.patch.ac391fdc0bad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108536#discussion_r552331765
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2519,7 +2519,7 @@ in {
>  
>    google-auth-oauthlib = callPackage ../development/python-modules/google-auth-oauthlib { };
>  
> -  google-cloud-access-context-manager = callPackage ../development/python-modules/google-cloud-access-context-manager { };
> +  google_cloud_access_context_manager = callPackage ../development/python-modules/google_cloud_access_context_manager { };

You already changed a lot of these.... but 

Please normalize the attribute name. According to the [python contributing guidelines](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines), package names within nix should follow [PEP 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names)
