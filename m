From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube3d: 5.4.4 -> 5.4.8
Date: Thu, 30 Mar 2023 14:05:44 +0000
Message-ID: <219825.rc1153318684@nixpkgs.nixlore.dev>
In-Reply-To: <219825.patch.928447d274f6@nixpkgs.nixlore.dev>
References: <219825@nixpkgs.nixlore.dev> <219825.patch.928447d274f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219825#discussion_r1153318684
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39266,7 +39266,7 @@ with pkgs;
>    dapper = callPackage ../development/tools/dapper { };
>  
>    kube3d =  callPackage ../applications/networking/cluster/kube3d {
> -    buildGoModule = buildGo118Module; # tests fail with 1.19
> +    buildGoModule = buildGo120Module;

Thats the default, so we could remove it
