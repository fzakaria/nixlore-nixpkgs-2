From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temurin-bin: init, semeru-bin: init, adoptopenjdk-bin: remove 13, 14, 17
Date: Mon, 04 Oct 2021 09:42:30 +0000
Message-ID: <140364.rc721203318@nixpkgs.nixlore.dev>
In-Reply-To: <140364.patch.c74221839b5e@nixpkgs.nixlore.dev>
References: <140364@nixpkgs.nixlore.dev> <140364.patch.c74221839b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140364#discussion_r721203318
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin-bin/jdk-linux.nix b/pkgs/development/compilers/temurin-bin/jdk-linux.nix
> @@ -0,0 +1,14 @@
> [...]
> +in
> +{
> +  jdk-8 = common { sourcePerArch = sources.openjdk8.linux.jdk.hotspot; };
> +  jre-8 = common { sourcePerArch = sources.openjdk8.linux.jre.hotspot; };
> +  jdk-11 = common { sourcePerArch = sources.openjdk11.linux.jdk.hotspot; };
> +  jre-11 = common { sourcePerArch = sources.openjdk11.linux.jre.hotspot; };
> +  jdk-16 = common { sourcePerArch = sources.openjdk16.linux.jdk.hotspot; };
> +  jdk-17 = common { sourcePerArch = sources.openjdk17.linux.jdk.hotspot; };

Can we maybe shorten the part after sources?
