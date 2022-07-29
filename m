From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME_42_=E2=86=92_43?=
Date: Fri, 29 Jul 2022 18:01:17 +0000
Message-ID: <182618.rc933503129@nixpkgs.nixlore.dev>
In-Reply-To: <182618.rc933477403@nixpkgs.nixlore.dev>
References: <182618@nixpkgs.nixlore.dev> <182618.rc933477403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182618#discussion_r933503129
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/evolution-data-server/default.nix b/pkgs/desktops/gnome/core/evolution-data-server/default.nix
> @@ -125,10 +129,37 @@ stdenv.mkDerivation rec {
> [...]
> +        {
> +          inherit src;
> +          nativeBuildInputs = [
> +            git
> +            coccinelle
> +          ];
> +        }
> +        ''

Right, nixpkgs-fmt does something between these two styles so I went with the more consistent one that is also fine with nixpkgs-fmt.
