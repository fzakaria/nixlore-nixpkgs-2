From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotktrix: init at 0.1.1
Date: Sat, 05 Mar 2022 20:21:03 +0000
Message-ID: <162571.rc820144385@nixpkgs.nixlore.dev>
In-Reply-To: <162571.rc820140495@nixpkgs.nixlore.dev>
References: <162571@nixpkgs.nixlore.dev> <162571.rc820140495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162571#discussion_r820144385
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1882,6 +1882,10 @@ with pkgs;
>  
>    gopacked = callPackage ../applications/misc/gopacked { };
>  
> +  gotktrix = callPackage ../applications/networking/instant-messengers/gotktrix {
> +    buildGoModule = buildGo117Module;

I just realized that `buildGoModule` is now `buildGo117Module`.
