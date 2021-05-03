From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bucklespring: init at 2021-01-21
Date: Mon, 03 May 2021 09:05:22 +0000
Message-ID: <110454.rc624964262@nixpkgs.nixlore.dev>
In-Reply-To: <110454.rc562530112@nixpkgs.nixlore.dev>
References: <110454@nixpkgs.nixlore.dev> <110454.rc562530112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110454#discussion_r624964262
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bucklespring/default.nix b/pkgs/applications/audio/bucklespring/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, libX11
> +}:
> +
> +with lib;
> +
> +stdenv.mkDerivation rec {
> +  pname = "bucklespring";
> +  version = "2021-01-21";

I'd agree with you in cases where there are no tagged releases, but there _are_ tagged releases, so this should follow the standard unstable- rule.

(I'm not saying the rule makes 100% sense and it's definitely worthwhile examining it, but a packaging PR isn't really the place to do that)
