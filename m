From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Tue, 31 Oct 2023 20:28:33 +0000
Message-ID: <181866.rc1378131981@nixpkgs.nixlore.dev>
In-Reply-To: <181866.rc1064406576@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev> <181866.rc1064406576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r1378131981
X-GitHub-Login: SuperSandro2000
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

You reverted this change later on
