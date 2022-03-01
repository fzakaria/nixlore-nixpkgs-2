From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Tue, 01 Mar 2022 20:25:54 +0000
Message-ID: <161788.rc817114654@nixpkgs.nixlore.dev>
In-Reply-To: <161788.patch.7481fa9135ab@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.patch.7481fa9135ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r817114654
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares-nixos-extensions/default.nix b/pkgs/tools/misc/calamares-nixos-extensions/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "calamares-nixos-extensions";
> +  version = "0.0.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/vlinkz/${pname}/archive/refs/tags/${version}.tar.gz";

should be moved to nixos org if not upstreamed
