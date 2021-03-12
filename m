From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mat2: init at 0.12.0
Date: Fri, 12 Mar 2021 18:58:59 +0000
Message-ID: <116005.rc593382601@nixpkgs.nixlore.dev>
In-Reply-To: <116005.rc593373310@nixpkgs.nixlore.dev>
References: <116005@nixpkgs.nixlore.dev> <116005.rc593373310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116005#discussion_r593382601
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2616,6 +2616,8 @@ in
>  
>    massren = callPackage ../tools/misc/massren { };
>  
> +  mat2 = with python3.pkgs; toPythonApplication mat2;

That's a mystery to me.
