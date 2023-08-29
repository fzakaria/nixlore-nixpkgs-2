From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] translatelocally-models: init
Date: Tue, 29 Aug 2023 23:25:33 +0000
Message-ID: <251119.rc1309445890@nixpkgs.nixlore.dev>
In-Reply-To: <251119.patch.8d101bcf31f0@nixpkgs.nixlore.dev>
References: <251119@nixpkgs.nixlore.dev> <251119.patch.8d101bcf31f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251119#discussion_r1309445890
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3332,6 +3332,8 @@ with pkgs;
>  
>    bashblog = callPackage ../tools/text/bashblog { };
>  
> +  bergamot-models = recurseIntoAttrs (callPackages ../misc/bergamot-models { });

(I'm not sure of the convention here.
Should it be `bergamot-models` or `bergamotModels`?)
