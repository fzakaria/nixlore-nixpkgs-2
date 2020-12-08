From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli: 1.18.150 -> 1.18.185
Date: Tue, 08 Dec 2020 04:31:35 +0000
Message-ID: <104816.rc538026737@nixpkgs.nixlore.dev>
In-Reply-To: <104816.r546737568@nixpkgs.nixlore.dev>
References: <104816@nixpkgs.nixlore.dev> <104816.r546737568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104816#discussion_r538026737
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1273,6 +1273,8 @@ in {
>  
>    colorama = callPackage ../development/python-modules/colorama { };
>  
> +  colorama043 = callPackage ../development/python-modules/colorama/0.4.3.nix { };

please call this directly from awscli
