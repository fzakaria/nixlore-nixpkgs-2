From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pytest-postgresql: init at 4.1.1
Date: Mon, 07 Aug 2023 19:58:30 +0000
Message-ID: <206074.rc1286333186@nixpkgs.nixlore.dev>
In-Reply-To: <206074.patch.99752a7e403a@nixpkgs.nixlore.dev>
References: <206074@nixpkgs.nixlore.dev> <206074.patch.99752a7e403a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206074#discussion_r1286333186
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8925,6 +8931,8 @@ self: super: with self; {
>  
>    pytest-random-order = callPackage ../development/python-modules/pytest-random-order { };
>  
> +  pytest-redis = callPackage ../development/python-modules/pytest-redis { };

It seems like `pytest-redis` is not used in `pytest-postgresql`, please either separate this addition into a separate PR, or indicate its addition in the PR title.
