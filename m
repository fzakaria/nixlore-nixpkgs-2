From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packagekit: update to flakes branch
Date: Tue, 28 Jul 2020 06:14:52 +0000
Message-ID: <94055.rc461342059@nixpkgs.nixlore.dev>
In-Reply-To: <94055.patch.92a6ad8626eb@nixpkgs.nixlore.dev>
References: <94055@nixpkgs.nixlore.dev> <94055.patch.92a6ad8626eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94055#discussion_r461342059
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/packagekit.nix b/nixos/modules/services/misc/packagekit.nix
> @@ -34,29 +34,13 @@ in
> [...]
> -          <para>
> -          On NixOS however, we do not have a backend compatible with nix 2.0
> -          (refer to <link xlink:href="https://github.com/NixOS/nix/issues/233">this issue</link> so we have to force
> -          it to <literal>test_nop</literal> for now.
> -        '';
> -      };
>      };
>    };

I guess it doesn't make sense to have this option anymore. But you'll have to use `mkRemovedOptionModule`
