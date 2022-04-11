From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] faiss: init at 1.7.2
Date: Mon, 11 Apr 2022 00:35:06 +0000
Message-ID: <168197.rc846875105@nixpkgs.nixlore.dev>
In-Reply-To: <168197.patch.13aaa027b5fa@nixpkgs.nixlore.dev>
References: <168197@nixpkgs.nixlore.dev> <168197.patch.13aaa027b5fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168197#discussion_r846875105
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33023,6 +33023,11 @@ with pkgs;
>      jre = openjdk11;
>    };
>  
> +  faiss = callPackage ../development/libraries/science/math/faiss {
> +    pythonPackages = python3Packages;
> +    swig = swig4;

Is there anything special about swig4? Why not just let it use the default swig?
