From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e16: init at 1.0.23
Date: Mon, 12 Apr 2021 19:13:55 +0000
Message-ID: <119259.rc611888604@nixpkgs.nixlore.dev>
In-Reply-To: <119259.patch.86c72072fd7f@nixpkgs.nixlore.dev>
References: <119259@nixpkgs.nixlore.dev> <119259.patch.86c72072fd7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119259#discussion_r611888604
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/e16/default.nix b/pkgs/applications/window-managers/e16/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "e16";
> +  version = "1.0.23";
> +
> +  src = fetchurl {
> +    url = "http://downloads.sourceforge.net/sourceforge/enlightenment/e16-${version}.tar.xz";

Can we use the sourceforce mirror?
