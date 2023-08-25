From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] citron: init at 0.15.0
Date: Fri, 25 Aug 2023 11:38:09 +0000
Message-ID: <250939.rc1305547591@nixpkgs.nixlore.dev>
In-Reply-To: <250939.patch.aba1c995d4b1@nixpkgs.nixlore.dev>
References: <250939@nixpkgs.nixlore.dev> <250939.patch.aba1c995d4b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250939#discussion_r1305547591
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/citron/default.nix b/pkgs/tools/misc/citron/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-6wJ4UfiwpV9zFuBR8SYj6eBiRqQitFs7wRe5R51Z3SA=";
> +  };
> +
> +  cargoHash = "sha256-xTmhgE4iHydhZBMrHWqQUcS9KDlZAzW2CmPGpJr40Fw=";
> +
> +  buildInputs = [ dbus ];
> +  nativeBuildInputs = [ installShellFiles pkg-config ];

```suggestion

  nativeBuildInputs = [ installShellFiles pkg-config ];
```
