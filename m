From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyrr: 0.10.3 -> unstable-2022-07-22
Date: Fri, 24 Mar 2023 17:35:50 +0000
Message-ID: <221879.rc1147885794@nixpkgs.nixlore.dev>
In-Reply-To: <221879.patch.cb619a09e024@nixpkgs.nixlore.dev>
References: <221879@nixpkgs.nixlore.dev> <221879.patch.cb619a09e024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221879#discussion_r1147885794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrr/default.nix b/pkgs/development/python-modules/pyrr/default.nix
> @@ -1,18 +1,20 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "adamlwgriffiths";
> +    repo = "Pyrr";
> +    rev = "f6c8698c48a75f3fb7ad0d47d0ce80a04f87ba2f";
> +    hash = "sha256-u9O52MQskZRzw0rBH6uPdXdikWLJe7wyBZGNKIFA4BA=";
>    };
>  
>    buildInputs = [ setuptools ];

This should likely either be in native or propagated build inputs.
