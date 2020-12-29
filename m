From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microplane: init at 0.0.25
Date: Tue, 29 Dec 2020 03:49:14 +0000
Message-ID: <107861.rc549558033@nixpkgs.nixlore.dev>
In-Reply-To: <107861.patch.bd287c9d8828@nixpkgs.nixlore.dev>
References: <107861@nixpkgs.nixlore.dev> <107861.patch.bd287c9d8828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107861#discussion_r549558033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/microplane/default.nix b/pkgs/tools/misc/microplane/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  # git checkout v<version>
> +  # dep2nix
> +
> +  goDeps = ./deps.nix;
> +
> +  buildFlagsArray = ''
> +    -ldflags=
> +    -X main.version=v${version}

```suggestion
    -ldflags="-s -w -X main.version=v${version}"
```
