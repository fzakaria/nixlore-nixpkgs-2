From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-haystack: fix build
Date: Sun, 09 Apr 2023 02:03:33 +0000
Message-ID: <222404.rc1161180549@nixpkgs.nixlore.dev>
In-Reply-To: <222404.patch.085d453852d0@nixpkgs.nixlore.dev>
References: <222404@nixpkgs.nixlore.dev> <222404.patch.085d453852d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222404#discussion_r1161180549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-haystack/default.nix b/pkgs/development/python-modules/django-haystack/default.nix
> @@ -45,12 +46,36 @@ buildPythonPackage rec {
> [...]
>      pysolr
>      python-dateutil
>      requests
>      whoosh
>    ];
>  
> +  disabledTestPaths = [
> +    # Failing tests

more important: why?
