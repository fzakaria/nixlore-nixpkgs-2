From: "Rampoina" <Rampoina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hex-a-hop: init at 1.1.0
Date: Sat, 01 Apr 2023 18:04:34 +0000
Message-ID: <224248.rc1155150637@nixpkgs.nixlore.dev>
In-Reply-To: <224248.rc1155146832@nixpkgs.nixlore.dev>
References: <224248@nixpkgs.nixlore.dev> <224248.rc1155146832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224248#discussion_r1155150637
X-GitHub-Login: Rampoina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hex-a-hop/default.nix b/pkgs/games/hex-a-hop/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +   postFixup = ''
> +     install -Dm644 ${./hex-a-hop.png} $out/share/icons/${pname}.png
> +   '';
> +
> +   meta = {
> +     description = "A puzzle game based on hexagonal tiles";
> +     homepage = "http://hexahop.sourceforge.net";
> +     license = lib.licenses.gpl2;

On debian it's tagged as GPL2+ https://metadata.ftp-master.debian.org/changelogs/main/h/hex-a-hop/stable_copyright
