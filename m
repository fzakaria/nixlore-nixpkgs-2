From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytree: init at 2.02
Date: Wed, 24 Jun 2020 00:08:39 +0000
Message-ID: <91373.rc444573960@nixpkgs.nixlore.dev>
In-Reply-To: <91373.patch.0757cd4dbd17@nixpkgs.nixlore.dev>
References: <91373@nixpkgs.nixlore.dev> <91373.patch.0757cd4dbd17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91373#discussion_r444573960
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ytree/default.nix b/pkgs/tools/misc/ytree/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "ytree";
> +  version = "2.02";
> +
> +  src = fetchurl {
> +    url = "https:/han.de/~werner/${pname}-${version}.tar.gz";

Should be `https://`, not `https:/` :-)
