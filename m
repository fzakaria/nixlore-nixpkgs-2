From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Wed, 26 Apr 2023 13:12:29 +0000
Message-ID: <225513.rc1177859914@nixpkgs.nixlore.dev>
In-Reply-To: <225513.rc1172384721@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.rc1172384721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1177859914
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15339,6 +15339,8 @@ with pkgs;
>    julia-stable-bin = julia_18-bin;
>    julia-bin = julia-stable-bin;
>  
> +  juliaWithPackages = callPackage ../development/julia-modules { };

Okay, this is done in the latest commit
