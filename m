From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gam: init at 6.22
Date: Sat, 02 Jul 2022 16:51:29 +0000
Message-ID: <178893.rc912380569@nixpkgs.nixlore.dev>
In-Reply-To: <178893.rc907087057@nixpkgs.nixlore.dev>
References: <178893@nixpkgs.nixlore.dev> <178893.rc907087057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178893#discussion_r912380569
X-GitHub-Login: thanegill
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

Got it working with `--run`.
