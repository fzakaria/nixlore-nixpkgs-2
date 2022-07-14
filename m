From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temurin-bin: init, semeru-bin: init, adoptopenjdk-bin: remove 13, 14, 17
Date: Thu, 14 Jul 2022 23:06:00 +0000
Message-ID: <140364.rc921640910@nixpkgs.nixlore.dev>
In-Reply-To: <140364.patch.c74221839b5e@nixpkgs.nixlore.dev>
References: <140364@nixpkgs.nixlore.dev> <140364.patch.c74221839b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140364#discussion_r921640910
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12388,113 +12388,49 @@ with pkgs;
> [...]
> +  semeru-jre-bin-16 = javaPackages.compiler.semeru-bin.jre-16;
> +  semeru-bin-11 = javaPackages.compiler.semeru-bin.jdk-11;
> +  semeru-jre-bin-11 = javaPackages.compiler.semeru-bin.jre-11;
> +  semeru-bin-8 = javaPackages.compiler.semeru-bin.jdk-8;
> +  semeru-jre-bin-8 = javaPackages.compiler.semeru-bin.jre-8;
> +
> +  semeru-bin = semeru-bin-11;
> +  semeru-jre-bin = semeru-bin;

```suggestion
  temurin-bin-17 = javaPackages.compiler.temurin-bin.jdk-17;
  temurin-jre-bin-17 = javaPackages.compiler.temurin-bin.jre-17;
  temurin-bin-16 = javaPackages.compiler.temurin-bin.jdk-16;
  temurin-jre-bin-16 = javaPackages.compiler.temurin-bin.jre-16;
  temurin-bin-11 = javaPackages.compiler.temurin-bin.jdk-11;
  temurin-jre-bin-11 = javaPackages.compiler.temurin-bin.jre-11;
  temurin-bin-8 = javaPackages.compiler.temurin-bin.jdk-8;
  temurin-jre-bin-8 = javaPackages.compiler.temurin-bin.jre-8;

  temurin-bin = temurin-bin-17;
  temurin-jre-bin = temurin-jre-bin-17;

  semeru-bin-17 = javaPackages.compiler.semeru-bin.jdk-17;
  semeru-jre-bin-17 = javaPackages.compiler.semeru-bin.jre-17;
  semeru-bin-16 = javaPackages.compiler.semeru-bin.jdk-16;
  semeru-jre-bin-16 = javaPackages.compiler.semeru-bin.jre-16;
  semeru-bin-11 = javaPackages.compiler.semeru-bin.jdk-11;
  semeru-jre-bin-11 = javaPackages.compiler.semeru-bin.jre-11;
  semeru-bin-8 = javaPackages.compiler.semeru-bin.jdk-8;
  semeru-jre-bin-8 = javaPackages.compiler.semeru-bin.jre-8;

  semeru-bin = semeru-bin-17;
  semeru-jre-bin = semeru-jre-bin-17;
```

Why not expose the full matrix of versions? They seem to work fine on my machine.
