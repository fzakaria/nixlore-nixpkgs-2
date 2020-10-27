From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_stdenv/check-meta:_add_hint_to_NIXPKGS=5FALLOW?= =?utf-8?q?=5F*_for_unfree/broken/=E2=80=A6?=
Date: Tue, 27 Oct 2020 09:53:01 +0000
Message-ID: <101833.rc512550624@nixpkgs.nixlore.dev>
In-Reply-To: <101833.patch.4a26f177c930@nixpkgs.nixlore.dev>
References: <101833@nixpkgs.nixlore.dev> <101833.patch.4a26f177c930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101833#discussion_r512550624
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -88,13 +88,28 @@ let
> [...]
> +           $ export ${remediation_env_var allow_attr}=1
> +
> +      b) For `nixos-rebuild` you can set
>          { nixpkgs.config.allow${allow_attr} = true; }
>        in configuration.nix to override this.
>  
> -      b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
> +      c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add

Is variable in the line below here correct?
