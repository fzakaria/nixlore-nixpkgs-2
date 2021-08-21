From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-bash-completion: init at 0.17.0
Date: Sat, 21 Aug 2021 12:20:37 +0000
Message-ID: <133721.rc693347993@nixpkgs.nixlore.dev>
In-Reply-To: <133721.patch.058898039637@nixpkgs.nixlore.dev>
References: <133721@nixpkgs.nixlore.dev> <133721.patch.058898039637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133721#discussion_r693347993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/yarn-completion/default.nix b/pkgs/shells/bash/yarn-completion/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, installShellFiles
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "yarn-bash-completion";
> +  version = "0.17.0";
> +
> +  src = fetchurl {

Please use fetchFromGitHub instead.
