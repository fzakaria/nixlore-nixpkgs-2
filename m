From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sage: 9.5 -> 9.6
Date: Mon, 23 May 2022 15:56:43 +0000
Message-ID: <171511.rc879629047@nixpkgs.nixlore.dev>
In-Reply-To: <171511.rc879323881@nixpkgs.nixlore.dev>
References: <171511@nixpkgs.nixlore.dev> <171511.rc879323881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171511#discussion_r879629047
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sage.nix b/pkgs/applications/science/math/sage/sage.nix
> @@ -58,7 +49,7 @@ stdenv.mkDerivation rec {
>      quicktest = sage-tests.override { longTests = false; timeLimit = 600; }; # as many tests as possible in ~10m
>      doc = sagedoc;
>      lib = sage-with-env.env.lib;
> -    kernelspec = jupyter-kernel-definition;
> +    kernelspec = jupyter-kernel-specs.definition.sagemath;

Whoops, sorry and thanks for the report! #174139
