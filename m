From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fix override
Date: Sat, 29 Apr 2023 23:50:01 +0000
Message-ID: <179906.rc1181142088@nixpkgs.nixlore.dev>
In-Reply-To: <179906.patch.af7323d1a8ca@nixpkgs.nixlore.dev>
References: <179906@nixpkgs.nixlore.dev> <179906.patch.af7323d1a8ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179906#discussion_r1181142088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35501,15 +35501,21 @@ with pkgs;
>  
>    mpvc = callPackage ../applications/misc/mpvc { };
>  
> -  discord = callPackage ../applications/networking/instant-messengers/discord {
> +  discord = import ../applications/networking/instant-messengers/discord {

This should have gotten a comment because this is rather unusual
