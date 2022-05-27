From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: add option to disable systemd support
Date: Fri, 27 May 2022 15:43:28 +0000
Message-ID: <174774.rc883734271@nixpkgs.nixlore.dev>
In-Reply-To: <174774.patch.50b21c666f4c@nixpkgs.nixlore.dev>
References: <174774@nixpkgs.nixlore.dev> <174774.patch.50b21c666f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174774#discussion_r883734271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -6,7 +6,9 @@
>  , python3
>  , meson
>  , ninja
> +, eudev
>  , systemd
> +, enableSystemd ? stdenv.isLinux

Does eudev work on something not linux?
