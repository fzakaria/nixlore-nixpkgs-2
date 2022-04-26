From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apc-temp-fetch: init at 0.0.1
Date: Tue, 26 Apr 2022 23:42:49 +0000
Message-ID: <166409.rc859230142@nixpkgs.nixlore.dev>
In-Reply-To: <166409@nixpkgs.nixlore.dev>
References: <166409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166409#discussion_r859230142
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -565,6 +565,8 @@ in {
>  
>    apcaccess = callPackage ../development/python-modules/apcaccess { };
>  
> +  APC-Temp-fetch = callPackage ../development/python-modules/APC-Temp-fetch { };

Please normalize the attribute name. According to the [python contributing guidelines](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines), package names within nix should follow [PEP 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names)
