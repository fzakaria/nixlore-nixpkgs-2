From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nbclassic: fix build failure due to nodejs deps
Date: Mon, 15 Aug 2022 13:30:33 +0000
Message-ID: <186703.rc945738360@nixpkgs.nixlore.dev>
In-Reply-To: <186703.rc945564877@nixpkgs.nixlore.dev>
References: <186703@nixpkgs.nixlore.dev> <186703.rc945564877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186703#discussion_r945738360
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6053,6 +6053,8 @@ in {
>  
>    notebook = callPackage ../development/python-modules/notebook { };
>  
> +  notebook_shim = callPackage ../development/python-modules/notebook_shim { };

I am curious about the rule to name the attribute. I was under the impression that the same name used by `pip install` should be used as attribute (in this case `notebook_shim`).
