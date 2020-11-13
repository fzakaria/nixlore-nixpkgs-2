From: "zyansheep" <zyansheep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lunar-client: init at version 2.4.0
Date: Fri, 13 Nov 2020 17:29:11 +0000
Message-ID: <103229.rc523109848@nixpkgs.nixlore.dev>
In-Reply-To: <103229.rc522786797@nixpkgs.nixlore.dev>
References: <103229@nixpkgs.nixlore.dev> <103229.rc522786797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103229#discussion_r523109848
X-GitHub-Login: zyansheep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5112,6 +5112,8 @@ in
>  
>    ltwheelconf = callPackage ../applications/misc/ltwheelconf { };
>  
> +  lunar-client = callPackage ../games/lunar-client {};
> +

nah, I totally missed that too!
