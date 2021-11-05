From: "tanneberger" <tanneberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lingua-franca: init with 0.1.0
Date: Fri, 05 Nov 2021 20:52:10 +0000
Message-ID: <144794.rc743970395@nixpkgs.nixlore.dev>
In-Reply-To: <144794.rc743960650@nixpkgs.nixlore.dev>
References: <144794@nixpkgs.nixlore.dev> <144794.rc743960650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144794#discussion_r743970395
X-GitHub-Login: tanneberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/lingua-franca/default.nix b/pkgs/development/compilers/lingua-franca/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +let
> +  version = "0.1.0";
> +in
> +stdenv.mkDerivation {
> +  name = "lfc";
> +  version = version;
> +
> +  src = fetchTarball {

Just out of curiosity what is the problem with fetchTarball ?
