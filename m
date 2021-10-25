From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rust-analyzer: 2021-09-20 -> 2021-10-25 and fix build
Date: Mon, 25 Oct 2021 19:13:04 +0000
Message-ID: <142851.rc735887141@nixpkgs.nixlore.dev>
In-Reply-To: <142851.patch.55226a0d9e1c@nixpkgs.nixlore.dev>
References: <142851@nixpkgs.nixlore.dev> <142851.patch.55226a0d9e1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142851#discussion_r735887141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -89,6 +89,8 @@ let
>            pkgs.lib.makeBinPath [ pkgs.nodejs ]
>          }
>        '';
> +      # See: https://github.com/NixOS/nixpkgs/issues/142196
> +      meta.broken = true;

```suggestion
      # See: https://github.com/NixOS/nixpkgs/issues/142196
      # [...]/@hyperspace/cli/node_modules/.bin/node-gyp-build: /usr/bin/env: bad interpreter: No such file or directory
      meta.broken = true;
```

That is nice that you created an issue but probably no one really reads it and it just adds to the pile in the end and is forgotten.
