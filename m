From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trimmomatic: init at 0.39
Date: Fri, 08 Sep 2023 20:36:21 +0000
Message-ID: <253909.rc1320315513@nixpkgs.nixlore.dev>
In-Reply-To: <253909.rc1319207249@nixpkgs.nixlore.dev>
References: <253909@nixpkgs.nixlore.dev> <253909.rc1319207249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253909#discussion_r1320315513
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/trimmomatic/default.nix b/pkgs/applications/science/biology/trimmomatic/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +, jdk8_headless
> +, jre_minimal
> +, lib
> +, makeWrapper
> +, stdenv
> +}:
> +let
> +  my_jre = jre_minimal.override {

OK, I can add it as a callPackage arg if that's better.
