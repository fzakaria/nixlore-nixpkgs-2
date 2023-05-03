From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toastify: init at 0.5.2
Date: Wed, 03 May 2023 00:39:57 +0000
Message-ID: <229534.rc1183159877@nixpkgs.nixlore.dev>
In-Reply-To: <229534.rc1183138798@nixpkgs.nixlore.dev>
References: <229534@nixpkgs.nixlore.dev> <229534.rc1183138798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229534#discussion_r1183159877
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10746,6 +10746,8 @@ with pkgs;
>  
>    tinystatus = callPackage ../tools/networking/tinystatus { };
>  
> +  toastify = callPackage ../tools/misc/toastify {};

had to do this manually, it kept telling me the diff changed on webui even after refreshing
