From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dbus-broker: 29 -> 31, use external c-util dependencies
Date: Fri, 17 Jun 2022 11:50:31 +0000
Message-ID: <173007.rc900044465@nixpkgs.nixlore.dev>
In-Reply-To: <173007.patch.35cb05a15110@nixpkgs.nixlore.dev>
References: <173007@nixpkgs.nixlore.dev> <173007.patch.35cb05a15110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173007#discussion_r900044465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/c-util/c-dvar/default.nix b/pkgs/development/libraries/c-util/c-dvar/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "c-dvar";
> +  version = "unstable-2022-05-03";
> +
> +  nativeBuildInputs = [
> +    meson ninja pkg-config
> +    c-stdaux c-utf8

This line is buildInputs.
