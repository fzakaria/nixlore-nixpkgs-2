From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Tue, 25 Jul 2023 15:09:02 +0000
Message-ID: <238378.rc1273701186@nixpkgs.nixlore.dev>
In-Reply-To: <238378.patch.22f9b7b27941@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.patch.22f9b7b27941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1273701186
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvoikko/default.nix b/pkgs/development/libraries/libvoikko/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, autoreconfHook
> +, hfst-ospell
> +, fetchFromGitHub
> +, pkg-config
> +, python3
> +}:
> +
> +stdenv.mkDerivation rec {

Same here
