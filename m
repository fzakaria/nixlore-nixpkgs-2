From: "tanneberger" <tanneberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lingua-franca: init with 0.1.0
Date: Mon, 08 Nov 2021 16:21:48 +0000
Message-ID: <144794.rc744886109@nixpkgs.nixlore.dev>
In-Reply-To: <144794.rc744319241@nixpkgs.nixlore.dev>
References: <144794@nixpkgs.nixlore.dev> <144794.rc744319241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144794#discussion_r744886109
X-GitHub-Login: tanneberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/lingua-franca/default.nix b/pkgs/development/compilers/lingua-franca/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation {
> +  name = "lfc";
> +  version = "0.1.0";
> +
> +  src = fetchGit {
> +    url = "https://github.com/revol-xut/lingua-franca-nix-releases.git";
> +    rev = "11c6d5297cd63bf0b365a68c5ca31ec80083bd05";
> +    ref = "master";

removed ref and added sha256
