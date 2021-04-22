From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.stevedore: 3.2.2 -> 3.3.0
Date: Thu, 22 Apr 2021 23:09:22 +0000
Message-ID: <120274.rc618808155@nixpkgs.nixlore.dev>
In-Reply-To: <120274.patch.a6c65d3e59eb@nixpkgs.nixlore.dev>
References: <120274@nixpkgs.nixlore.dev> <120274.patch.a6c65d3e59eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120274#discussion_r618808155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stevedore/default.nix b/pkgs/development/python-modules/stevedore/default.nix
> @@ -10,23 +10,28 @@
> [...]
>  
>    doCheck = false;
>    pythonImportsCheck = [ "stevedore" ];
>  
>    meta = with lib; {
>      description = "Manage dynamic plugins for Python applications";
> -    homepage = "https://pypi.python.org/pypi/stevedore";
> +    homepage = "https://docs.openstack.org/stevedore/";

Missing maintainer.
