From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add 'cookbook', a simple recipe hoster
Date: Sun, 08 Jan 2023 18:30:44 +0000
Message-ID: <209725.rc1064184503@nixpkgs.nixlore.dev>
In-Reply-To: <209725.patch.e01bab08ad7a@nixpkgs.nixlore.dev>
References: <209725@nixpkgs.nixlore.dev> <209725.patch.e01bab08ad7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209725#discussion_r1064184503
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cookbook.nix b/nixos/modules/services/web-apps/cookbook.nix
> @@ -0,0 +1,116 @@
> +{ config, lib, pkgs, utils, ... }:
> +with lib;

```suggestion
```

Instead, use explicit `inherit (lib) ...`
