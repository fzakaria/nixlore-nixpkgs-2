From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fnott: init at 1.1.0
Date: Sat, 07 Aug 2021 14:03:29 +0000
Message-ID: <132968.rc684636854@nixpkgs.nixlore.dev>
In-Reply-To: <132968.rc684615058@nixpkgs.nixlore.dev>
References: <132968@nixpkgs.nixlore.dev> <132968.rc684615058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132968#discussion_r684636854
X-GitHub-Login: polykernel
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

thanks, I didn't know fetchFromGitea existed. I will open another PR.
