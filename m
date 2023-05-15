From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Nixpkgs invocation helper modules
Date: Mon, 15 May 2023 14:19:08 +0000
Message-ID: <231940.rc1193913437@nixpkgs.nixlore.dev>
In-Reply-To: <231940.rc1193605149@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev> <231940.rc1193605149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940#discussion_r1193913437
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/module/module.nix b/pkgs/top-level/module/module.nix
> @@ -0,0 +1,176 @@
> [...]
> +                kerberos = self.libkrb5;
> +              };
> +            })
> +          ]
> +        '';
> +      type = types.listOf overlayType;
> +      description = lib.mdDoc ''
> +        List of overlays to use with the Nix Packages collection.

Not my writing, but this occurs in a couple of places. Applying and leaving the rest for a separate PR.
