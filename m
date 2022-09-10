From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniplayer: init at 1.7.0
Date: Sat, 10 Sep 2022 19:43:20 +0000
Message-ID: <190380.rc967695389@nixpkgs.nixlore.dev>
In-Reply-To: <190380.patch.78758c07b6dd@nixpkgs.nixlore.dev>
References: <190380@nixpkgs.nixlore.dev> <190380.patch.78758c07b6dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190380#discussion_r967695389
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8276,6 +8276,10 @@ with pkgs;
>  
>    minidlna = callPackage ../tools/networking/minidlna { };
>  
> +  miniplayer = callPackage ../applications/audio/miniplayer {
> +    python3Packages = python39Packages;

I just double checked and couldn't find a reason to use python 3.9 in the upstream source code.
