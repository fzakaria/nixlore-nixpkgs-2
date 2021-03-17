From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.yapf: 0.30.0 -> 0.31.0
Date: Wed, 17 Mar 2021 08:08:06 +0000
Message-ID: <116523.rc595790297@nixpkgs.nixlore.dev>
In-Reply-To: <116523.patch.4cfce71f3177@nixpkgs.nixlore.dev>
References: <116523@nixpkgs.nixlore.dev> <116523.patch.4cfce71f3177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116523#discussion_r595790297
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9360,6 +9360,8 @@ in
>  
>    yafaray-core = callPackage ../tools/graphics/yafaray-core { };
>  
> +  yapf = with pythonPackages; toPythonApplication yapf;

Please add this in a separate commit.
