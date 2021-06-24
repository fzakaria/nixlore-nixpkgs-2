From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a fourth hint for `nix run`
Date: Thu, 24 Jun 2021 09:53:39 +0000
Message-ID: <117842.rc657802740@nixpkgs.nixlore.dev>
In-Reply-To: <117842.rc602805607@nixpkgs.nixlore.dev>
References: <117842@nixpkgs.nixlore.dev> <117842.rc602805607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117842#discussion_r657802740
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -133,6 +133,9 @@ let
>        c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
>          { allow${allow_attr} = true; }
>        to ~/.config/nixpkgs/config.nix.
> +
> +      d) If you are using `nix run`, in addition to one of the fixes above, you
> +      may need to use the `--impure` flag as well.

"If you are using a prerelease version of nix (eg. flake enabled), you need to use the `--impure` flag in combination with solution a) or c)"
