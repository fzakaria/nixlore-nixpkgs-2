From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coreboot-toolchain: Introduce update script
Date: Wed, 06 Oct 2021 22:03:37 +0000
Message-ID: <140383.rc723708231@nixpkgs.nixlore.dev>
In-Reply-To: <140383@nixpkgs.nixlore.dev>
References: <140383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140383#discussion_r723708231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/sources.nix b/pkgs/development/tools/misc/coreboot-toolchain/sources.nix
> @@ -0,0 +1,51 @@
> +{ fetchurl }: [
> +  {
> +    name = "gmp-6.2.0.tar.xz";
> +    archive = fetchurl {
> +      sha256 = "09hmg8k63mbfrx1x3yy6y1yzbbq85kw5avbibhcgrg9z3ganr3i5";
> +      url = "https://ftpmirror.gnu.org/gmp/gmp-6.2.0.tar.xz";

I think we have a mirror:// for ftp.gnu.org.
