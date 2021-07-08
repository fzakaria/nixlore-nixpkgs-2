From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CP2K: init at 8.2.0
Date: Thu, 08 Jul 2021 22:43:01 +0000
Message-ID: <129662.rc666562371@nixpkgs.nixlore.dev>
In-Reply-To: <129662.patch.e503e43a03db@nixpkgs.nixlore.dev>
References: <129662@nixpkgs.nixlore.dev> <129662.patch.e503e43a03db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129662#discussion_r666562371
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/cp2k/default.nix b/pkgs/applications/science/chemistry/cp2k/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +    cp exe/${arch}/* $out/bin
> +
> +    for i in cp2k cp2k_shell graph; do
> +      wrapProgram $out/bin/$i.${cp2kVersion} \
> +        --set-default CP2K_DATA_DIR $out/share/cp2k
> +    done
> +
> +    # Is always built.

```suggestion
```
