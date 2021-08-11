From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] bash: default to 5
Date: Wed, 11 Aug 2021 11:46:09 +0000
Message-ID: <131681.rc686751947@nixpkgs.nixlore.dev>
In-Reply-To: <131681.rc686728094@nixpkgs.nixlore.dev>
References: <131681@nixpkgs.nixlore.dev> <131681.rc686728094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131681#discussion_r686751947
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10443,24 +10443,15 @@ in
>  
>    any-nix-shell = callPackage ../shells/any-nix-shell { };
>  
> -  bash = lowPrio (callPackage ../shells/bash/4.4.nix {
> +  bash = lowPrio (callPackage ../shells/bash/5.1.nix {

usually its `name_X` when extra versions are packaged for extra use (either older or newer than the main package)
