From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ukmm: init at 0.7.1
Date: Thu, 20 Apr 2023 23:43:23 +0000
Message-ID: <226992.rc1173179739@nixpkgs.nixlore.dev>
In-Reply-To: <226992.r1394886524@nixpkgs.nixlore.dev>
References: <226992@nixpkgs.nixlore.dev> <226992.r1394886524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226992#discussion_r1173179739
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ukmm/default.nix b/pkgs/applications/emulators/ukmm/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A new mod manager for The Legend of Zelda: Breath of the Wild. Successor to BCML.";
> +    homepage = "https://github.com/NiceneNerd/ukmm";
> +    changelog = "https://github.com/NiceneNerd/ukmm/releases/tag/v${version}";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [];

This shouldn't be empty (See [CONTRIBUTING.md#submitting-changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes)), would you be willing to maintain this?

You could add yourself to [the maintainers list](https://github.com/NixOS/nixpkgs/blob/f17aa727523ece00fcadf56f49340bcdd81a74c1/maintainers/maintainer-list.nix).
