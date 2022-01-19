From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratman: init at 0.3.1
Date: Wed, 19 Jan 2022 12:57:31 +0000
Message-ID: <155619.rc787718451@nixpkgs.nixlore.dev>
In-Reply-To: <155619.patch.f97806e5b7eb@nixpkgs.nixlore.dev>
References: <155619@nixpkgs.nixlore.dev> <155619.patch.f97806e5b7eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155619#discussion_r787718451
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9124,6 +9124,8 @@ with pkgs;
>  
>    rarian = callPackage ../development/libraries/rarian { };
>  
> +  ratman = callPackage ../tools/networking/ratman { };
> +

this line has trailing whitespace
