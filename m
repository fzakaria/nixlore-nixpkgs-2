From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.gudhi: init + several dependencies
Date: Fri, 20 Aug 2021 19:50:33 +0000
Message-ID: <133539.rc693184040@nixpkgs.nixlore.dev>
In-Reply-To: <133539.rc693181722@nixpkgs.nixlore.dev>
References: <133539@nixpkgs.nixlore.dev> <133539.rc693181722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133539#discussion_r693184040
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5569,6 +5571,8 @@ in {
>  
>    postorius = callPackage ../servers/mail/mailman/postorius.nix { };
>  
> +  POT = callPackage ../development/python-modules/pot { };

Thank you, missed the point about attrname in contribution guide.
