From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] OpenJDK: init 19.0.1
Date: Wed, 09 Nov 2022 02:32:02 +0000
Message-ID: <199802.rc1017343719@nixpkgs.nixlore.dev>
In-Reply-To: <199802.rc1014772459@nixpkgs.nixlore.dev>
References: <199802@nixpkgs.nixlore.dev> <199802.rc1014772459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199802#discussion_r1017343719
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/19.nix b/pkgs/development/compilers/openjdk/openjfx/19.nix
> @@ -0,0 +1,123 @@
> [...]
> +  };
> +
> +in makePackage {
> +  pname = "openjfx-modular-sdk";
> +
> +  gradleProperties = ''
> +    COMPILE_MEDIA = true
> +    COMPILE_WEBKIT = false

I mean maybe it's possible to use the webkit files from the maven central directly?

> Gradle has a task to automate downloading officially released libraries from MavenCentral.

Not sure if this can be used directly.
