From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temurin-bin: init, semeru-bin: init, adoptopenjdk-bin: remove 13, 14, 17
Date: Sat, 16 Jul 2022 09:38:55 +0000
Message-ID: <140364.rc922658352@nixpkgs.nixlore.dev>
In-Reply-To: <140364.rc921640910@nixpkgs.nixlore.dev>
References: <140364@nixpkgs.nixlore.dev> <140364.rc921640910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140364#discussion_r922658352
X-GitHub-Login: taku0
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

Those JREs were not available when this PR was written.  I have incorporated your suggestions.
