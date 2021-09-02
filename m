From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r-modules: R bioc updater revised
Date: Thu, 02 Sep 2021 05:06:37 +0000
Message-ID: <127790.rc700747963@nixpkgs.nixlore.dev>
In-Reply-To: <127790.rc699065078@nixpkgs.nixlore.dev>
References: <127790@nixpkgs.nixlore.dev> <127790.rc699065078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127790#discussion_r700747963
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/r.section.md b/doc/languages-frameworks/r.section.md
> @@ -100,19 +100,23 @@ re-enter the shell.
> [...]
> -mv bioc-packages.nix.new bioc-packages.nix
> -
>  Rscript generate-r-packages.R bioc-annotation > bioc-annotation-packages.nix.new
> -mv bioc-annotation-packages.nix.new bioc-annotation-packages.nix
> -
>  Rscript generate-r-packages.R bioc-experiment > bioc-experiment-packages.nix.new
> +
> +sleep 1

Sure, I will remove it.
