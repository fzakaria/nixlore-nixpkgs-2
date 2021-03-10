From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: fixup build on i686
Date: Wed, 10 Mar 2021 10:34:29 +0000
Message-ID: <115735.rc591334333@nixpkgs.nixlore.dev>
In-Reply-To: <115735.patch.2b933b6f2d4d@nixpkgs.nixlore.dev>
References: <115735@nixpkgs.nixlore.dev> <115735.patch.2b933b6f2d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115735#discussion_r591334333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
> @@ -15,6 +15,12 @@ stdenv.mkDerivation rec {
>      sha256 = "puAkSGL0DD0JUWejPdzr7zKIW2UP2soBBtgm2msUKzA=";
>    };
>  
> +  # We have no LTO on i686 since commit 22284b0

Please use the long sha as in the future this might become ambiguous.
