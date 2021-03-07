From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlclient: init at 4.12.0
Date: Sun, 07 Mar 2021 21:56:57 +0000
Message-ID: <106052.rc589094287@nixpkgs.nixlore.dev>
In-Reply-To: <106052.patch.ca9c13d1bf9d@nixpkgs.nixlore.dev>
References: <106052@nixpkgs.nixlore.dev> <106052.patch.ca9c13d1bf9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106052#discussion_r589094287
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/tlclient/default.nix b/pkgs/applications/networking/remote/tlclient/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "tlclient";
> +  version = "4.12.0-6517";
> +
> +  src = fetchurl {
> +    # x86_64 arch tarball
> +    url = "https://www.cendio.com/downloads/clients/tl-${version}-client-linux-dynamic-x86_64.tar.gz";
> +    sha256 = "0qpn28sh3p13f581gmdl3j59m40iwlpm6bpar7qiz1kr7cwlrzim";

04pnw13vj04lxkfq4vvjsxy1lj6sb5wsivf51rmb349b4g0g9fb5
