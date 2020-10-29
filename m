From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init at 1.5
Date: Thu, 29 Oct 2020 21:36:16 +0000
Message-ID: <101933.rc514582406@nixpkgs.nixlore.dev>
In-Reply-To: <101933.patch.c16ba375f9ca@nixpkgs.nixlore.dev>
References: <101933@nixpkgs.nixlore.dev> <101933.patch.c16ba375f9ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101933#discussion_r514582406
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.5.nix b/pkgs/development/compilers/julia/1.5.nix
> @@ -0,0 +1,163 @@
> [...]
> +
> +with stdenv.lib;
> +
> +let
> +  majorVersion = "1";
> +  minorVersion = "5";
> +  maintenanceVersion = "2";
> +  src_sha256 = "0g24v1clkcj1vnw16jxx6rav4hqaiag0nvd6iyvgc2c7l9k59g7g";

Doesn't seem necessary.
