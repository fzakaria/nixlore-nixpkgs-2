From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temurin-bin: init, semeru-bin: init, adoptopenjdk-bin: remove 13, 14, 17
Date: Sat, 16 Jul 2022 18:00:46 +0000
Message-ID: <140364.rc922705530@nixpkgs.nixlore.dev>
In-Reply-To: <140364.patch.c74221839b5e@nixpkgs.nixlore.dev>
References: <140364@nixpkgs.nixlore.dev> <140364.patch.c74221839b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140364#discussion_r922705530
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12388,113 +12388,49 @@ with pkgs;
> [...]
> -
> -  adoptopenjdk-jre-openj9-bin-8 = if stdenv.isLinux
> -    then callPackage adoptopenjdk-bin-8-packages-linux.jre-openj9 {}
> -    else callPackage adoptopenjdk-bin-8-packages-darwin.jre-openj9 {};
> +  temurin-bin-17 = javaPackages.compiler.temurin-bin.jdk-17;
> +  temurin-jre-bin-17 = javaPackages.compiler.temurin-bin.jre-17;
> +  temurin-bin-16 = javaPackages.compiler.temurin-bin.jdk-16;
> +  temurin-jre-bin-16 = javaPackages.compiler.temurin-bin.jre-16;

```suggestion
```
