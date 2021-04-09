From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: add updateScript and update versions
Date: Fri, 09 Apr 2021 01:16:00 +0000
Message-ID: <118831.rc610256672@nixpkgs.nixlore.dev>
In-Reply-To: <118831.rc609998469@nixpkgs.nixlore.dev>
References: <118831@nixpkgs.nixlore.dev> <118831.rc609998469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118831#discussion_r610256672
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -103,6 +105,31 @@ in stdenv.mkDerivation ({
> [...]
> +      set -ox errexit
> +      PATH=${
> +        lib.makeBinPath [
> +          common-updater-scripts
> +          coreutils
> +          git
> +          gnused
> +        ]

I wanted to shorten the amount of lines to make the derivation not bigger as it is. If you like it this way out is fine for me, too and it won't block the merge.
