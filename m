From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-native: init at 1.5.31
Date: Wed, 22 Sep 2021 20:56:12 +0000
Message-ID: <138343.rc714304959@nixpkgs.nixlore.dev>
In-Reply-To: <138343.patch.40ec6c3010ee@nixpkgs.nixlore.dev>
References: <138343@nixpkgs.nixlore.dev> <138343.patch.40ec6c3010ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138343#discussion_r714304959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/kotlin/default.nix b/pkgs/development/compilers/kotlin/default.nix
> @@ -1,43 +1,100 @@
> [...]
> +  description = "A modern programming language that makes developers happier";
> +  longDescription = ''
> +    Kotlin is a modern but already mature programming language aimed to make
> +    developers happier. It’s concise, safe, interoperable with Java and other
> +    languages, and provides many ways to reuse code between multiple platforms
> +    for productive programming.
> +  '';
> +in {

Why are those variables in the let in block?
