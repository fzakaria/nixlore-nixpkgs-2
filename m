From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scream: 3.4 -> 3.6
Date: Sun, 11 Apr 2021 23:11:15 +0000
Message-ID: <99414.rc611259169@nixpkgs.nixlore.dev>
In-Reply-To: <99414.patch.c219dfc43458@nixpkgs.nixlore.dev>
References: <99414@nixpkgs.nixlore.dev> <99414.patch.c219dfc43458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99414#discussion_r611259169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8060,8 +8060,9 @@ in
>  
>    scmpuff = callPackage ../applications/version-management/git-and-tools/scmpuff { };
>  
> -  scream-receivers = callPackage ../misc/scream-receivers {
> +  scream = callPackage ../applications/audio/scream {
>      pulseSupport = config.pulseaudio or false;
> +    alsaSupport = stdenv.isLinux;

```suggestion
```
