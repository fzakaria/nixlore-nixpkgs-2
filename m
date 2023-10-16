From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reactphysics3d: init at 0.9.0
Date: Mon, 16 Oct 2023 18:39:15 +0000
Message-ID: <258555.rc1361131650@nixpkgs.nixlore.dev>
In-Reply-To: <258555.rc1348317012@nixpkgs.nixlore.dev>
References: <258555@nixpkgs.nixlore.dev> <258555.rc1348317012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258555#discussion_r1361131650
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/reactphysics3d/default.nix b/pkgs/development/libraries/reactphysics3d/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "reactphysics3d";
> +  version = "0.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "DanielChappuis";
> +    repo = "reactphysics3d";
> +    rev = "v${finalAttrs.version}";

Unfortunate, I'm the one who told them to use finalAttrs. As far as I know, it's the preferred pattern.
