From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dosemu2: init at git 2020-11-04
Date: Wed, 04 Nov 2020 19:32:21 +0000
Message-ID: <102819.rc517582927@nixpkgs.nixlore.dev>
In-Reply-To: <102819.patch.dc2e34075dbc@nixpkgs.nixlore.dev>
References: <102819@nixpkgs.nixlore.dev> <102819.patch.dc2e34075dbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102819#discussion_r517582927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dosemu2/default.nix b/pkgs/misc/emulators/dosemu2/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +        if [ -n "$prefix" ]; then
> +          mkdir -p "$prefix";
> +        fi;
> +        make SHELL="$(which bash)" PREFIX="$prefix" install
> +

```suggestion
```
