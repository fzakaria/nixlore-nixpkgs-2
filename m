From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xemu: init at 0.7.84
Date: Thu, 16 Feb 2023 09:58:56 +0000
Message-ID: <216528.rc1108255694@nixpkgs.nixlore.dev>
In-Reply-To: <216528.rc1108224146@nixpkgs.nixlore.dev>
References: <216528@nixpkgs.nixlore.dev> <216528.rc1108224146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216528#discussion_r1108255694
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/xemu/default.nix b/pkgs/applications/emulators/xemu/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +, vte
> +}:
> +
> +let
> +
> +
> +
> +in stdenv.mkDerivation rec {

yes, fixed it
