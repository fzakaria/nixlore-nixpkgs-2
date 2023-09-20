From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.ray: clean up
Date: Wed, 20 Sep 2023 03:42:47 +0000
Message-ID: <256222.rc1330939214@nixpkgs.nixlore.dev>
In-Reply-To: <256222.rc1330924498@nixpkgs.nixlore.dev>
References: <256222@nixpkgs.nixlore.dev> <256222.rc1330924498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256222#discussion_r1330939214
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11114,7 +11114,7 @@ self: super: with self; {
>  
>    rawkit = callPackage ../development/python-modules/rawkit { };
>  
> -  ray = callPackage ../development/python-modules/ray { redis = pkgs.redis; };

The Python library isn't used or redis isn't used?
