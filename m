From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-ident: switch to python3 interpreter
Date: Thu, 30 Jul 2020 11:03:02 +0000
Message-ID: <92912.rc462919459@nixpkgs.nixlore.dev>
In-Reply-To: <92912.rc462918654@nixpkgs.nixlore.dev>
References: <92912@nixpkgs.nixlore.dev> <92912.rc462918654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92912#discussion_r462919459
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6926,7 +6926,7 @@ in
>  
>    ssdeep = callPackage ../tools/security/ssdeep { };
>  
> -  ssh-ident = callPackage ../tools/networking/ssh-ident { };
> +  ssh-ident = python3.pkgs.callPackage ../tools/networking/ssh-ident { };

so what is the correct way to migrate to python3 ?
