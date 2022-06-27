From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gam: init at 6.22
Date: Mon, 27 Jun 2022 19:01:54 +0000
Message-ID: <178893.rc907706872@nixpkgs.nixlore.dev>
In-Reply-To: <178893.rc907087057@nixpkgs.nixlore.dev>
References: <178893@nixpkgs.nixlore.dev> <178893.rc907087057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178893#discussion_r907706872
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/gam/default.nix b/pkgs/tools/admin/gam/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  ];
> +
> +  # Use XDG-ish dirs for configuration. Maybe more than these needed.
> +  makeWrapperArgs = [
> +      "--set-default GAMUSERCONFIGDIR '~/.config/gam'"
> +      "--set-default GAMCACHEDIR '~/.cache/gam'"
> +      "--set-default GAMDRIVEDIR '~/'"
> +    ];

Not sure how to proceed here then. Maybe you can ask for help on Discourse.
