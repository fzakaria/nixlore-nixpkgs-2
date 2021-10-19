From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Common lisp update
Date: Tue, 19 Oct 2021 14:05:21 +0000
Message-ID: <142209.rc731904761@nixpkgs.nixlore.dev>
In-Reply-To: <142209.rc731859349@nixpkgs.nixlore.dev>
References: <142209@nixpkgs.nixlore.dev> <142209.rc731859349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142209#discussion_r731904761
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/lisp-packages.nix b/pkgs/development/lisp-modules/lisp-packages.nix
> @@ -205,5 +205,47 @@ let lispPackages = rec {
> [...]
>    };
> +
> +  mgl = buildLispPackage rec {
> +    baseName = "mgl";
> +    version = "2021-10-07";
> +    description = "MGL is a machine learning library for backpropagation neural networks, boltzmann machines, gaussian processes and more";
> +    deps = with pkgs.lispPackages; [
> +      alexandria closer-mop array-operations lla cl-reexport mgl-mat mgl-pax

Ah right, now that I expanded the diff for the generated pacakge graph, I found it.
