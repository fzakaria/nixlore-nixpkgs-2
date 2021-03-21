From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add iim
Date: Sun, 21 Mar 2021 20:11:00 +0000
Message-ID: <91657.rc598330968@nixpkgs.nixlore.dev>
In-Reply-To: <91657.patch.bfc46fec84c7@nixpkgs.nixlore.dev>
References: <91657@nixpkgs.nixlore.dev> <91657.patch.bfc46fec84c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91657#discussion_r598330968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/iim/default.nix b/pkgs/applications/networking/irc/iim/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  buildPhase = "make iim CFLAGS='-D_GNU_SOURCE -std=c99 -Os -Wall -Wextra -pedantic'";
> +
> +  installPhase = "install -D iim $out/bin/iim";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/c00kiemon5ter/iim";
> +    license = licenses.mit;
> +    description = "iim is as a complete rewrite of the original ii from suckless.org";

Adding yourself as a maintainer is required.
