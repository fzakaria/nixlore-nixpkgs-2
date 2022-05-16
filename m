From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libsForQt5.plasmaMobileGear: 21.08 -> 22.04
Date: Mon, 16 May 2022 13:24:30 +0000
Message-ID: <153329.rc873722620@nixpkgs.nixlore.dev>
In-Reply-To: <153329.patch.8056dd08c69b@nixpkgs.nixlore.dev>
References: <153329@nixpkgs.nixlore.dev> <153329.patch.8056dd08c69b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153329#discussion_r873722620
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/plasma-mobile/neochat.nix b/pkgs/applications/plasma-mobile/neochat.nix
> @@ -46,6 +36,7 @@ mkDerivation rec {
>      kdbusaddons
>      kio
>      ki18n
> +    kio

`kio` twice?
