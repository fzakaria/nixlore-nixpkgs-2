From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fnott: init at 1.1.0
Date: Sat, 07 Aug 2021 10:18:18 +0000
Message-ID: <132968.rc684615058@nixpkgs.nixlore.dev>
In-Reply-To: <132968.patch.bd78959cba29@nixpkgs.nixlore.dev>
References: <132968@nixpkgs.nixlore.dev> <132968.patch.bd78959cba29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132968#discussion_r684615058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fnott/default.nix b/pkgs/applications/misc/fnott/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +, fcft
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "fnott";
> +  version = "1.1.0";
> +
> +  src = fetchgit {

this should be fetchFromGitea.
