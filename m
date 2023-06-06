From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.oauthlib: add some key reverse dependencies to `passthru.tests`
Date: Tue, 06 Jun 2023 21:24:36 +0000
Message-ID: <191404.rc1220386207@nixpkgs.nixlore.dev>
In-Reply-To: <191404.patch.f9dee9b38587@nixpkgs.nixlore.dev>
References: <191404@nixpkgs.nixlore.dev> <191404.patch.f9dee9b38587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191404#discussion_r1220386207
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oauthlib/default.nix b/pkgs/development/python-modules/oauthlib/default.nix
> @@ -38,6 +45,15 @@ buildPythonPackage rec {
> [...]
>    ];
>  
> +  passthru.tests = {
> +    inherit
> +      django-allauth
> +      django-oauth-toolkit
> +      google-auth-oauthlib
> +      jupyterhub

Currently marked broken and would be inconvenient to have ofborg abort due to that. Feel free to remove and self-merge.
