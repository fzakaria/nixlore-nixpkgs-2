From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses.*: Enable on aarch64-linux
Date: Sun, 01 Jan 2023 01:40:44 +0000
Message-ID: <205940.rc1059695436@nixpkgs.nixlore.dev>
In-Reply-To: <205940.patch.2c3e53a6cdcc@nixpkgs.nixlore.dev>
References: <205940@nixpkgs.nixlore.dev> <205940.patch.2c3e53a6cdcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205940#discussion_r1059695436
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
> @@ -61,15 +72,18 @@ in rec {
> [...]
>        };
>    };
>  
>    ### Eclipse Scala SDK
>  
>    eclipse-scala-sdk =
> -    buildEclipseUnversioned.override { jdk = jdk8; gtk = gtk2; } {
> +    (buildEclipseUnversioned.override { jdk = jdk8; gtk = gtk2; } {

Do we really need gtk2?
