From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] keycloak: add support for plugins
Date: Mon, 13 Dec 2021 16:55:20 +0000
Message-ID: <140406.rc767943854@nixpkgs.nixlore.dev>
In-Reply-To: <140406.rc721166445@nixpkgs.nixlore.dev>
References: <140406@nixpkgs.nixlore.dev> <140406.rc721166445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140406#discussion_r767943854
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/java-modules/maven-fod.nix b/pkgs/development/java-modules/maven-fod.nix
> @@ -0,0 +1,55 @@
> [...]
> +    inherit src;
> +
> +    buildInputs = [
> +      maven
> +    ];
> +
> +    buildPhase = ''
> +      mvn package -Dmaven.repo.local=$out/.m2 -P desktop,all-platforms

Added `mvnParameters`
