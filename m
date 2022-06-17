From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ferdium: init at 6.0.0-nightly.40
Date: Fri, 17 Jun 2022 08:49:08 +0000
Message-ID: <173582.rc899911293@nixpkgs.nixlore.dev>
In-Reply-To: <173582.rc899632161@nixpkgs.nixlore.dev>
References: <173582@nixpkgs.nixlore.dev> <173582.rc899632161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173582#discussion_r899911293
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5967,6 +5967,10 @@ with pkgs;
>      mkFranzDerivation = callPackage ../applications/networking/instant-messengers/franz/generic.nix { };
>    };
>  
> +  ferdium = callPackage ../applications/networking/instant-messengers/ferdium {
> +    mkFranzDerivation = callPackage ../applications/networking/instant-messengers/franz/generic.nix { };

I concur with @SuperSandro2000. We can probably expose this to top-level and use in both `ferdium` and `franz`.
