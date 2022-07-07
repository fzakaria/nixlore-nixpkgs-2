From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler-agent: init at 13.0.2
Date: Thu, 07 Jul 2022 09:47:42 +0000
Message-ID: <179963.rc915681749@nixpkgs.nixlore.dev>
In-Reply-To: <179963.rc915328555@nixpkgs.nixlore.dev>
References: <179963@nixpkgs.nixlore.dev> <179963.rc915328555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179963#discussion_r915681749
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/default.nix b/pkgs/development/tools/java/jprofiler/default.nix
> @@ -1,45 +1,45 @@
> [...]
> +, musl
> +, component ? "ui"
>  }:
>  
>  let
> -  inherit (stdenv.hostPlatform) system;
> -  pname = "jprofiler";
> +  versions = import ./version.nix;

I guess I've found much better naming: artefacts.
