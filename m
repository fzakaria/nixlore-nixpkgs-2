From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Thu, 22 Oct 2020 16:56:06 +0000
Message-ID: <100660.rc510316226@nixpkgs.nixlore.dev>
In-Reply-To: <100660.rc510161866@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.rc510161866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r510316226
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,351 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/java
> +
> +    # create a symbolic link for the repository directory
> +    ln -s ${repository} $out/repository

Please see the comment above about the _CLASSPATH_ value in the jar's MANIFEST file.
