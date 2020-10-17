From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Sat, 17 Oct 2020 08:17:43 +0000
Message-ID: <100660.rc506879033@nixpkgs.nixlore.dev>
In-Reply-To: <100660.r510968163@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.r510968163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r506879033
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,298 @@
> [...]
> +    mvn --offline -Dmaven.repo.local=${repository} package;
> +  '';
> +
> +  installPhase = ''
> +    # create the bin directory
> +    mkdir -p $out/bin
> +    # create a symbolic link for the lib directory
> +    ln -s ${repository} $out/lib

Why is this needed?
