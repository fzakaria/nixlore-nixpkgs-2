From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segger-systemview: init at 352a
Date: Mon, 18 Nov 2024 18:53:58 +0000
Message-ID: <214195.rc1847097367@nixpkgs.nixlore.dev>
In-Reply-To: <214195.rc1644268804@nixpkgs.nixlore.dev>
References: <214195@nixpkgs.nixlore.dev> <214195.rc1644268804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214195#discussion_r1847097367
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/segger-systemview/package.nix b/pkgs/by-name/se/segger-systemview/package.nix
> @@ -0,0 +1,188 @@
> [...]
> +      [2]: https://www.segger.com/purchase/licensing/
> +    '';
> +      fetchurl {
> +        inherit url;
> +        inherit (platform) sha256;
> +      };
> +
> +  qt4-bundled = stdenv.mkDerivation {

> If I could, I would just provide this package out-of tree, similar to how e.g. Arch ([aur.archlinux.org/packages/jlink-systemview](https://aur.archlinux.org/packages/jlink-systemview)) does it, but this does not work for nixpkgs. I do not have the bandwidth to maintain an eternal fork for a simple package.

There is the https://github.com/nix-community/NUR.

Edit: oh, I see this was already linked below.
