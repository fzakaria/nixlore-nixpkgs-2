From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temurin-bin: init, semeru-bin: init, adoptopenjdk-bin: remove 13, 14, 17
Date: Thu, 14 Jul 2022 23:07:01 +0000
Message-ID: <140364.rc921641332@nixpkgs.nixlore.dev>
In-Reply-To: <140364.patch.c74221839b5e@nixpkgs.nixlore.dev>
References: <140364@nixpkgs.nixlore.dev> <140364.patch.c74221839b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140364#discussion_r921641332
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin-bin/jdk-darwin.nix b/pkgs/development/compilers/temurin-bin/jdk-darwin.nix
> @@ -0,0 +1,14 @@
> [...]
> +in
> +{
> +  jdk-8 = common { sourcePerArch = sources.jdk.openjdk8; };
> +  jre-8 = common { sourcePerArch = sources.jre.openjdk8; };
> +  jdk-11 = common { sourcePerArch = sources.jdk.openjdk11; };
> +  jre-11 = common { sourcePerArch = sources.jre.openjdk11; };
> +  jdk-16 = common { sourcePerArch = sources.jdk.openjdk16; };
> +  jdk-17 = common { sourcePerArch = sources.jdk.openjdk17; };

```suggestion
  jdk-8 = common { sourcePerArch = sources.jdk.openjdk8; };
  jre-8 = common { sourcePerArch = sources.jre.openjdk8; };
  jdk-11 = common { sourcePerArch = sources.jdk.openjdk11; };
  jre-11 = common { sourcePerArch = sources.jre.openjdk11; };
  jdk-16 = common { sourcePerArch = sources.jdk.openjdk16; };
  jre-16 = common { sourcePerArch = sources.jre.openjdk16; };
  jdk-17 = common { sourcePerArch = sources.jdk.openjdk17; };
  jre-17 = common { sourcePerArch = sources.jre.openjdk17; };
```
