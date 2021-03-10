From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: fixup build on i686
Date: Wed, 10 Mar 2021 17:22:20 +0000
Message-ID: <115735.rc591719156@nixpkgs.nixlore.dev>
In-Reply-To: <115735.patch.2b933b6f2d4d@nixpkgs.nixlore.dev>
References: <115735@nixpkgs.nixlore.dev> <115735.patch.2b933b6f2d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115735#discussion_r591719156
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
> @@ -12,9 +12,15 @@ stdenv.mkDerivation rec {
>      owner = "KevinOConnor";
>      repo = "klipper";
>      rev = "ef4d9c3abd30ae8a485020fd9ff2fb4529a143b3";
> -    sha256 = "puAkSGL0DD0JUWejPdzr7zKIW2UP2soBBtgm2msUKzA=";
> +    sha256 = "sha256-puAkSGL0DD0JUWejPdzr7zKIW2UP2soBBtgm2msUKzA=";

Why change the hash format? Could you leave it untouched?
