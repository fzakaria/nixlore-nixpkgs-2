From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: Mimic upstream install script
Date: Thu, 19 Nov 2020 08:22:22 +0000
Message-ID: <104190.rc526671666@nixpkgs.nixlore.dev>
In-Reply-To: <104190.patch.b36416898954@nixpkgs.nixlore.dev>
References: <104190@nixpkgs.nixlore.dev> <104190.patch.b36416898954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104190#discussion_r526671666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/default.nix b/pkgs/development/interpreters/clojure/default.nix
> @@ -14,22 +14,30 @@ stdenv.mkDerivation rec {
> [...]
> -      cp clojure-tools-${version}.jar $out/libexec
> -      cp example-deps.edn $out
> -      cp deps.edn $out
> -      cp exec.jar $out
> +      clojure_lib_dir=$out
> +      bin_dir=$out/bin
>  
> +

```suggestion

```
