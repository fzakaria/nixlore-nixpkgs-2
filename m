From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Sat, 17 Oct 2020 08:18:22 +0000
Message-ID: <100660.rc506879853@nixpkgs.nixlore.dev>
In-Reply-To: <100660.r510968163@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.r510968163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r506879853
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,298 @@
> [...]
> +    # create the bin directory
> +    mkdir -p $out/bin
> +    # create a symbolic link for the lib directory
> +    ln -s ${repository} $out/lib
> +    # copy out the JAR
> +    # Maven already setup the classpath to use m2 repository layout
> +    # with the prefix of lib/
> +    cp target/${pname}-${version}.jar $out/

Shouldn't this be `$out/share/java/` as in "Building a JAR"?
