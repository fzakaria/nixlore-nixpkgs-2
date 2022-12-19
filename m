From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gruvbox-gtk-theme: init at unstable-2022-12-09
Date: Mon, 19 Dec 2022 23:54:00 +0000
Message-ID: <206936.rc1052738506@nixpkgs.nixlore.dev>
In-Reply-To: <206936.patch.19ae60662f76@nixpkgs.nixlore.dev>
References: <206936@nixpkgs.nixlore.dev> <206936.patch.19ae60662f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206936#discussion_r1052738506
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/gruvbox-gtk-theme/default.nix b/pkgs/data/themes/gruvbox-gtk-theme/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +}:
> +stdenvNoCC.mkDerivation rec {
> +  pname = "gruvbox-gtk-theme";
> +  version = "unstable-2022-12-09";
> +
> +  src = fetchFromGitHub {
> +    owner = "Fausto-Korpsvart";
> +    repo = pname;

Use the exact same name here used in the github project url. Do not assume this is case-insensitive.
