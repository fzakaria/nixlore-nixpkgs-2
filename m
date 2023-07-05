From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/maven: prefer maven.buildMavenPackage over mvn2nix
Date: Wed, 05 Jul 2023 11:39:04 +0000
Message-ID: <240553.rc1252980561@nixpkgs.nixlore.dev>
In-Reply-To: <240553.patch.3bf9e658814b@nixpkgs.nixlore.dev>
References: <240553@nixpkgs.nixlore.dev> <240553.patch.3bf9e658814b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240553#discussion_r1252980561
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
> @@ -4,6 +4,92 @@ Maven is a well-known build tool for the Java ecosystem however it has some chal
> [...]
> +    homepage = "https://github.com/intoolswetrust/jd-cli";
> +    license = licenses.gpl3;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ majiir ];
> +  };
> +}:
> +
> +```nix

Seems duplicated?
