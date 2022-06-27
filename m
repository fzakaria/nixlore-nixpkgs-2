From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gam: init at 6.22
Date: Mon, 27 Jun 2022 04:40:37 +0000
Message-ID: <178893.rc906966495@nixpkgs.nixlore.dev>
In-Reply-To: <178893.rc906607981@nixpkgs.nixlore.dev>
References: <178893@nixpkgs.nixlore.dev> <178893.rc906607981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178893#discussion_r906966495
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/gam/default.nix b/pkgs/tools/admin/gam/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    passlib
> +    pathvalidate
> +    setuptools
> +  ];
> +
> +  # Use XDG-ish dirs for configuration. Maybe more than these needed.
> +  makeWrapperArgs = [
> +      "--set GAMUSERCONFIGDIR '~/.config/gam'"

Used `--set-default` instead. I would like to use `XDG_CONFIG_HOME` and `XDG_CACHE_HOME`, but cannot find a simple way to do so.
