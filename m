From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.wsgiproxy2: 0.4.2 -> 0.5.1
Date: Wed, 01 Jun 2022 20:37:03 +0000
Message-ID: <175281.rc887276837@nixpkgs.nixlore.dev>
In-Reply-To: <175281.patch.f06f4663d207@nixpkgs.nixlore.dev>
References: <175281@nixpkgs.nixlore.dev> <175281.patch.f06f4663d207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175281#discussion_r887276837
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wsgiproxy2/default.nix b/pkgs/development/python-modules/wsgiproxy2/default.nix
> @@ -1,30 +1,39 @@
> [...]
>  
> -  propagatedBuildInputs = [ six webob ];
> +  propagatedBuildInputs = [
> +    webob
> +  ];
>  
> -  # circular dep on webtest
> +  # Circular dependency on webtest

This can easily be circumvented
