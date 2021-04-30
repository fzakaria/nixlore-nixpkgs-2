From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] phosh: init at 0.10.2
Date: Fri, 30 Apr 2021 08:18:52 +0000
Message-ID: <121226.rc623700661@nixpkgs.nixlore.dev>
In-Reply-To: <121226.patch.6704ec57101e@nixpkgs.nixlore.dev>
References: <121226@nixpkgs.nixlore.dev> <121226.patch.6704ec57101e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121226#discussion_r623700661
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7530,10 +7530,16 @@ in
>  
>    philter = callPackage ../tools/networking/philter { };
>  
> +  phoc = callPackage ../applications/misc/phoc {
> +    wlroots = wlroots_0_12;

I think taking `wlroots_0_12` as argument is better since that makes it obvious to anyone touching the expression that a non-standard version is used.
