From: "mcbeth" <mcbeth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spigot: init at 20200101
Date: Wed, 15 Jul 2020 17:11:40 +0000
Message-ID: <90061.rc455204146@nixpkgs.nixlore.dev>
In-Reply-To: <90061.rc455120204@nixpkgs.nixlore.dev>
References: <90061@nixpkgs.nixlore.dev> <90061.rc455120204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90061#discussion_r455204146
X-GitHub-Login: mcbeth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/spigot/default.nix b/pkgs/tools/misc/spigot/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "spigot";
> +  version = "20200101";
> +  src = fetchgit {
> +    url = "https://git.tartarus.org/simon/spigot.git";
> +    rev = "b1b0b20";

Okay, full rev is in there.  I'll reach out to Simon and see what he says about tagging.  In the mean time, anything else?
