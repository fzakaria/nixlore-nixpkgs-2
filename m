From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/navidrome: init module and test
Date: Sun, 06 Dec 2020 17:18:47 +0000
Message-ID: <106008.rc537083800@nixpkgs.nixlore.dev>
In-Reply-To: <106008.rc537080899@nixpkgs.nixlore.dev>
References: <106008@nixpkgs.nixlore.dev> <106008.rc537080899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106008#discussion_r537083800
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/navidrome/default.nix b/pkgs/servers/misc/navidrome/default.nix
> @@ -20,13 +26,17 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>       mkdir -p $out/bin
>       cp navidrome $out/bin
> +     mkdir -p $out/lib/systemd/system

I think I've seen someone build from source **and** use the binary release just for the `node` assets before :thinking: Sure, that is a bit hacky, but might be worth investigating in a future PR.
