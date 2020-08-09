From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dconf2nix: init at 0.5.0
Date: Sun, 09 Aug 2020 00:33:03 +0000
Message-ID: <94891.rc467518887@nixpkgs.nixlore.dev>
In-Reply-To: <94891.patch.b987a31379e6@nixpkgs.nixlore.dev>
References: <94891@nixpkgs.nixlore.dev> <94891.patch.b987a31379e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94891#discussion_r467518887
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/dconf2nix/default.nix b/pkgs/development/tools/haskell/dconf2nix/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +, lib, text
> +}:
> +
> +mkDerivation rec {
> +  pname   = "dconf2nix";
> +  version = "0.0.5";
> +
> +  src = builtins.fetchurl {

GitHub-generated archives can change hashes. Use `fetchFromGitHub`, which hashes the archive’s content.
