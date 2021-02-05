From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.docutils: add licensing details
Date: Fri, 05 Feb 2021 11:12:39 +0000
Message-ID: <112009.rc570894433@nixpkgs.nixlore.dev>
In-Reply-To: <112009.patch.774fba51d825@nixpkgs.nixlore.dev>
References: <112009@nixpkgs.nixlore.dev> <112009.patch.774fba51d825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112009#discussion_r570894433
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docutils/default.nix b/pkgs/development/python-modules/docutils/default.nix
> @@ -29,9 +29,10 @@ buildPythonPackage rec {
> [...]
>    '';
>  
> -  meta = {
> +  meta = with lib; {
>      description = "Python Documentation Utilities";
>      homepage = "http://docutils.sourceforge.net/";
> -    maintainers = with lib.maintainers; [ AndersonTorres ];
> +    license = with licenses; [ publicDomain bsd2 psfl gpl3Plus ];

```suggestion
    license = with licenses; [ publicDomain bsd2 psfl gpl3Plus ];
```

https://en.wikipedia.org/wiki/Python_Software_Foundation_License
