From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaycwd: init at 0.0.1
Date: Mon, 22 Mar 2021 23:51:21 +0000
Message-ID: <117176.rc599150410@nixpkgs.nixlore.dev>
In-Reply-To: <117176.rc599033135@nixpkgs.nixlore.dev>
References: <117176@nixpkgs.nixlore.dev> <117176.rc599033135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117176#discussion_r599150410
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/swaycwd/default.nix b/pkgs/tools/wayland/swaycwd/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      hash = "sha256-MkyY3wWByQo0l0J28xKDfGtxfazVPRyZHCObl9Fszh4=";
> +    };
> +
> +    configurePhase = ''
> +        {
> +        echo 'let enabledShells: seq[string] = @${builtins.toJSON enableShells}'
> +        echo 'export enabledShells'
> +        } | tee shells.nim

Nope, don't really remember why tee.
