From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rivercarro: init at 0.1.1
Date: Sat, 15 Jan 2022 18:39:26 +0000
Message-ID: <154946.rc785340696@nixpkgs.nixlore.dev>
In-Reply-To: <154946.patch.f2c9cb2bd897@nixpkgs.nixlore.dev>
References: <154946@nixpkgs.nixlore.dev> <154946.patch.f2c9cb2bd897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154946#discussion_r785340696
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rivercarro/default.nix b/pkgs/applications/misc/rivercarro/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, scdoc
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rivercarro";
> +  version = "0.1.1";
> +
> +  src = fetchgit {

Use `fetchFromSourcehut` instead.
