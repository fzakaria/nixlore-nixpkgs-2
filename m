From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyscf: 2.1.1 -> 2.2.0
Date: Wed, 15 Mar 2023 17:01:41 +0000
Message-ID: <221292.rc1137455624@nixpkgs.nixlore.dev>
In-Reply-To: <221292.patch.ac7245feed82@nixpkgs.nixlore.dev>
References: <221292@nixpkgs.nixlore.dev> <221292.patch.ac7245feed82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221292#discussion_r1137455624
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -17,21 +17,15 @@
> [...]
>      owner = "pyscf";
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-KMxwyAK00Zc0i76zWTMznfXQCVCt+4HOH8SlwuOCORk=";
> +    hash = "sha256-3ylFz5j176hBQLklLmVKltE8whynzojsoBEWjEL2M14=";
>    };
>  
> -  patches = [ (fetchpatch {

Please remove the `fetchpatch`  also from the inputs.
