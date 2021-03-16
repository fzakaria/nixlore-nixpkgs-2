From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.luv: init at 0.5.7
Date: Tue, 16 Mar 2021 04:49:27 +0000
Message-ID: <116490.rc594859409@nixpkgs.nixlore.dev>
In-Reply-To: <116490.patch.176ab26ccef8@nixpkgs.nixlore.dev>
References: <116490@nixpkgs.nixlore.dev> <116490.patch.176ab26ccef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116490#discussion_r594859409
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/luv/default.nix b/pkgs/development/ocaml-modules/luv/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +
> +buildDunePackage rec {
> +  pname = "luv";
> +  version = "0.5.7";
> +  useDune2 = true;
> +
> +  src = fetchurl {

Can we use fetchFromGitHub?
