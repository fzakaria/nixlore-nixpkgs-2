From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmscon: unstable-2018-09-07 -> 9.0.0
Date: Mon, 27 Jun 2022 03:01:42 +0000
Message-ID: <178749.rc906934443@nixpkgs.nixlore.dev>
In-Reply-To: <178749.patch.0bae8e87bbe6@nixpkgs.nixlore.dev>
References: <178749@nixpkgs.nixlore.dev> <178749.patch.0bae8e87bbe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178749#discussion_r906934443
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kmscon/default.nix b/pkgs/os-specific/linux/kmscon/default.nix
> @@ -33,14 +36,21 @@ stdenv.mkDerivation rec {
>      pango
>      pixman
>      systemd
> +    mesa
> +    cmake

Usually cmake is not recommended when using Meson+Ninja. What are you doing here?
