From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brmodelo: init at 3.31
Date: Thu, 07 Apr 2022 11:23:54 +0000
Message-ID: <161706.rc845019780@nixpkgs.nixlore.dev>
In-Reply-To: <161706.patch.77cb84ef5504@nixpkgs.nixlore.dev>
References: <161706@nixpkgs.nixlore.dev> <161706.patch.77cb84ef5504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161706#discussion_r845019780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/engineering/brmodelo/default.nix b/pkgs/applications/science/engineering/brmodelo/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    (makeDesktopItem {
> +      name = "brmodelo";
> +      desktopName = "brModelo";
> +      genericName = "Entity-relationship diagramming tool";
> +      exec = "brmodelo";
> +      icon = "brmodelo";
> +      comment = meta.description;
> +      categories = "Development;Education;Database;2DGraphics;ComputerScience;DataVisualization;Engineering;Java;";

``error: makeDesktopItem: value for categories must be a list!``

----

@ofborg eval
