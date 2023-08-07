From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.pyfuse3: 3.2.3 -> 3.3.0
Date: Mon, 07 Aug 2023 17:06:41 +0000
Message-ID: <247571.rc1286168778@nixpkgs.nixlore.dev>
In-Reply-To: <247571.patch.0dc3b107df04@nixpkgs.nixlore.dev>
References: <247571@nixpkgs.nixlore.dev> <247571.patch.0dc3b107df04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247571#discussion_r1286168778
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfuse3/default.nix b/pkgs/development/python-modules/pyfuse3/default.nix
> @@ -14,17 +14,17 @@
> [...]
>    pname = "pyfuse3";
> -  version = "3.2.3";
> +  version = "3.3.0";
>  
> -  disabled = pythonOlder "3.5";
> +  disabled = pythonOlder "3.8";
>  
>    format = "setuptools";

Since v3.2.3, seems like this package uses pyproject.toml. Can we make that switch?
