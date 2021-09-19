From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/owncast: init at 0.0.8
Date: Sun, 19 Sep 2021 15:40:15 +0000
Message-ID: <136233.rc711763397@nixpkgs.nixlore.dev>
In-Reply-To: <136233.patch.f0796912bc16@nixpkgs.nixlore.dev>
References: <136233@nixpkgs.nixlore.dev> <136233.patch.f0796912bc16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136233#discussion_r711763397
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/owncast/default.nix b/pkgs/servers/owncast/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +    setupScript = ''
> +      [ ! -d "$PWD/webroot" ] && (
> +        cp --no-preserve=mode -r "${placeholder "out"}/webroot" "$PWD"
> +      )
> +
> +      [ ! -d "$PWD/static" ] && (
> +        ln -s "${placeholder "out"}/static" "$PWD"

And here
