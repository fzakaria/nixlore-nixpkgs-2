From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fhs-userenv-bubblewrap: allow additional arguments to bwrap
Date: Fri, 31 Dec 2021 02:26:12 +0000
Message-ID: <152619.rc776910388@nixpkgs.nixlore.dev>
In-Reply-To: <152619.patch.3f76602c6d59@nixpkgs.nixlore.dev>
References: <152619@nixpkgs.nixlore.dev> <152619.patch.3f76602c6d59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152619#discussion_r776910388
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
> @@ -169,6 +172,7 @@ let
>        "''${ro_mounts[@]}"
>        "''${symlinks[@]}"
>        "''${auto_mounts[@]}"
> +      ${extraArgsString}

Nit: Inline this, it's clear what it does at a glance.
