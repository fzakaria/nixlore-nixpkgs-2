From: "Rampoina" <Rampoina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hex-a-hop: init at 1.1.0
Date: Sat, 15 Apr 2023 08:17:25 +0000
Message-ID: <224248.rc1167433890@nixpkgs.nixlore.dev>
In-Reply-To: <224248.rc1162672059@nixpkgs.nixlore.dev>
References: <224248@nixpkgs.nixlore.dev> <224248.rc1162672059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224248#discussion_r1167433890
X-GitHub-Login: Rampoina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hex-a-hop/default.nix b/pkgs/games/hex-a-hop/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  postFixup = ''
> +    install -Dm644 ${icon} $out/share/icons/${pname}.png
> +  '';
> +
> +  meta = {
> +    description = "A puzzle game based on hexagonal tiles";
> +    homepage = "http://hexahop.sourceforge.net";
> +    license = lib.licenses.gpl2Plus;

Sure, I only added the main one because that's what most packages on nixpkgs seem to be doing.
Should I add the other ones as listed by Debian? there's also some LGPL-2+ and LGPL-3+ files.
