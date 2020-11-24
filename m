From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylance: init at 220.11.0
Date: Tue, 24 Nov 2020 22:45:59 +0000
Message-ID: <103025.rc529960772@nixpkgs.nixlore.dev>
In-Reply-To: <103025.patch.b2e7efe29fc4@nixpkgs.nixlore.dev>
References: <103025@nixpkgs.nixlore.dev> <103025.patch.b2e7efe29fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103025#discussion_r529960772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -155,6 +155,22 @@ stdenv.lib.mapAttrs (_n: stdenv.lib.recurseIntoAttrs)
> [...]
> +
> +    buildInputs = [ nodePackages.pyright ];
> +
> +    meta = {
> +      license = stdenv.lib.licenses.unfree;
> +    };
> +
> +  };

```suggestion
    };
  };
```
