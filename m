From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Mon, 19 Oct 2020 20:53:18 +0000
Message-ID: <100660.rc508055392@nixpkgs.nixlore.dev>
In-Reply-To: <100660.rc506879853@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.rc506879853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r508055392
X-GitHub-Login: fzakaria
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

Fixed
