From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Remove myself as maintainer from packages
Date: Mon, 09 Nov 2020 10:12:10 +0000
Message-ID: <103189.rc519692725@nixpkgs.nixlore.dev>
In-Reply-To: <103189.patch.0cdbba10bae8@nixpkgs.nixlore.dev>
References: <103189@nixpkgs.nixlore.dev> <103189.patch.0cdbba10bae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103189#discussion_r519692725
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/freenet/default.nix b/pkgs/applications/networking/p2p/freenet/default.nix
> @@ -74,7 +74,7 @@ in stdenv.mkDerivation {
>      description = "Decentralised and censorship-resistant network";
>      homepage = "https://freenetproject.org/";
>      license = stdenv.lib.licenses.gpl2Plus;
> -    maintainers = [ stdenv.lib.maintainers.doublec ];
> +    maintainers = [ ];

any recommendation as to who could takeover ? othjerwise there is no one
