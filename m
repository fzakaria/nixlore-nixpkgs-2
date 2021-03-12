From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mat2: init at 0.12.0
Date: Fri, 12 Mar 2021 18:32:57 +0000
Message-ID: <116005.rc593373408@nixpkgs.nixlore.dev>
In-Reply-To: <116005.patch.bfd934cb2f6f@nixpkgs.nixlore.dev>
References: <116005@nixpkgs.nixlore.dev> <116005.patch.bfd934cb2f6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116005#discussion_r593373408
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2616,6 +2616,8 @@ in
>  
>    massren = callPackage ../tools/misc/massren { };
>  
> +  mat2 = with python3.pkgs; toPythonApplication mat2;

Fails to evaluate: https://gist.github.com/GrahamcOfBorg/f7ebfc5af0d22b9c6447546f7c51dd9a
