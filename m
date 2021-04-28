From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] last-resort: init at 13.001
Date: Wed, 28 Apr 2021 13:57:48 +0000
Message-ID: <120729.rc622206462@nixpkgs.nixlore.dev>
In-Reply-To: <120729.rc622122215@nixpkgs.nixlore.dev>
References: <120729@nixpkgs.nixlore.dev> <120729.rc622122215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120729#discussion_r622206462
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/last-resort/default.nix b/pkgs/data/fonts/last-resort/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, fetchurl }:
> +
> +let
> +  version = "13.001";
> +in fetchurl {
> +  name = "last-resort-${version}";

> I'm not opposed to changing this, but do you have any kind of consistent pattern to propose?

No, it's fine either way, I'd say.
