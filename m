From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ferdium: init at 6.0.0-nightly.40
Date: Fri, 17 Jun 2022 11:38:01 +0000
Message-ID: <173582.rc900036453@nixpkgs.nixlore.dev>
In-Reply-To: <173582.rc899632161@nixpkgs.nixlore.dev>
References: <173582@nixpkgs.nixlore.dev> <173582.rc899632161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173582#discussion_r900036453
X-GitHub-Login: SuperSandro2000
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

> I more or less copied everything from the ferdi/franz configs (seeing as these programs are very similar) which seem to do it this way. If we make it part of top level we probably should change these packages as well?

yes, we don't need and shouldn't do copy pasta this all the time.
