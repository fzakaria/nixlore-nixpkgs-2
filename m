From: "utybo" <utybo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gradle: use gradle properties instead of wrapper
Date: Mon, 02 Jan 2023 15:25:41 +0000
Message-ID: <207308.rc1060093101@nixpkgs.nixlore.dev>
In-Reply-To: <207308.rc1060056334@nixpkgs.nixlore.dev>
References: <207308@nixpkgs.nixlore.dev> <207308.rc1060056334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207308#discussion_r1060093101
X-GitHub-Login: utybo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/tests.nix b/pkgs/development/tools/build-managers/gradle/tests.nix
> @@ -0,0 +1,35 @@
> +{ runCommand, testers, jdk11, jdk17, stdenv }:
> +{ gradle, gradleWithToolchains ? null }:
> +
> +{
> +  version = testers.testVersion {
> +    package = gradle;
> +  };

(As such it's really only about the Gradle version, not the JDK)
