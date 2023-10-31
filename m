From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Tue, 31 Oct 2023 22:33:30 +0000
Message-ID: <181866.rc1378223959@nixpkgs.nixlore.dev>
In-Reply-To: <181866.rc1064406576@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev> <181866.rc1064406576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r1378223959
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xu4/default.nix b/pkgs/games/xu4/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    icon = "xu4";
> +    comment = "Ultima IV engine";
> +    desktopName = "xu4";
> +    categories = [ "Game" ];
> +  })];
> +
> +  meta = with lib; {
> +    homepage = "http://xu4.sourceforge.net/";

oops, reapplied in https://github.com/NixOS/nixpkgs/pull/181866/commits/467e54a9d3a81db5f064aa834b44eead13124b59
