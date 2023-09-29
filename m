From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add boot.initrd.unl0kr
Date: Fri, 29 Sep 2023 06:33:16 +0000
Message-ID: <218441.rc1340948272@nixpkgs.nixlore.dev>
In-Reply-To: <218441.rc1334866951@nixpkgs.nixlore.dev>
References: <218441@nixpkgs.nixlore.dev> <218441.rc1334866951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218441#discussion_r1340948272
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/unl0kr/default.nix b/pkgs/tools/misc/unl0kr/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +, meson
> +, ninja
> +, pkg-config
> +, scdoc
> +, SDL2
> +, SDL2_ttf
> +}:
> +stdenv.mkDerivation rec {

Done, thanks.
