From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.time-invariance-thesis-for-L: init
Date: Sun, 07 Nov 2021 19:46:54 +0000
Message-ID: <145000.rc744306860@nixpkgs.nixlore.dev>
In-Reply-To: <145000.rc744303898@nixpkgs.nixlore.dev>
References: <145000@nixpkgs.nixlore.dev> <145000.rc744303898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145000#discussion_r744306860
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/metacoq/default.nix b/pkgs/development/coq-modules/metacoq/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  owner = "MetaCoq";
> +
> +  release."8.13".rev = "v1.0-beta2-8.13";
> +  release."8.13".sha256 = "sha256-IC56/lEDaAylUbMCfG/3cqOBZniEQk8jmI053DBO5l8=";
> +
> +  inherit version;
> +  defaultVersion = with versions; switch coq.version [
> +    { case = range "8.11" "8.13"; out = "8.13"; }

I'm not sure about this yet because I haven't gotten metacoq to build
