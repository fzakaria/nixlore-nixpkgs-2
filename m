From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vintagestory: init at 1.15.5
Date: Fri, 27 Aug 2021 19:59:19 +0000
Message-ID: <135952.rc697688088@nixpkgs.nixlore.dev>
In-Reply-To: <135952.patch.176705c2953c@nixpkgs.nixlore.dev>
References: <135952@nixpkgs.nixlore.dev> <135952.patch.176705c2953c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135952#discussion_r697688088
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vintagestory/default.nix b/pkgs/games/vintagestory/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +      name = "vintagestory";
> +      desktopName = "Vintage Story";
> +      exec = "vintagestory";
> +      icon = "vintagestory";
> +      comment = "Innovate and explore in a sandbox world";
> +      type = "Application";
> +      categories = "Game;";
> +    }}/share/applications $out/share

There's an attribute called desktopItems that  should be used instead. As can be seen here: https://github.com/NixOS/nixpkgs/blob/b6312861504c24b206b1dfac898f3a22b9943aad/pkgs/applications/audio/helvum/default.nix#L33
