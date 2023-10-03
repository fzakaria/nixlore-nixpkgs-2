From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk21, openjfx21: init at 21
Date: Tue, 03 Oct 2023 17:21:15 +0000
Message-ID: <258507.rc1344469820@nixpkgs.nixlore.dev>
In-Reply-To: <258507.rc1343987765@nixpkgs.nixlore.dev>
References: <258507@nixpkgs.nixlore.dev> <258507.rc1343987765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258507#discussion_r1344469820
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin-bin/jdk-linux.nix b/pkgs/development/compilers/temurin-bin/jdk-linux.nix
> @@ -23,4 +23,7 @@ in
>  
>    jdk-20 = common { sourcePerArch = sources.jdk.openjdk20; };
>    jre-20 = common { sourcePerArch = sources.jre.openjdk20; };
> +
> +  jdk-21 = common { sourcePerArch = sources.jdk.openjdk21; };
> +  jre-21 = common { sourcePerArch = sources.jre.openjdk21; };

Oh huh, didn't know that. I could leave out temurin for now and use temurin 20 to bootstrap JDK 21, then make a separate PR later for temurin 21.
