From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tezos-node: init at 11.1
Date: Tue, 09 Nov 2021 18:46:51 +0000
Message-ID: <143320.rc745911925@nixpkgs.nixlore.dev>
In-Reply-To: <143320@nixpkgs.nixlore.dev>
References: <143320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143320#discussion_r745911925
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/tezos/node.nix b/nixos/modules/services/blockchain/tezos/node.nix
> @@ -0,0 +1,152 @@
> +# SPDX-FileCopyrightText: 2021 TQ Tezos <https://tqtezos.com/>
> +#
> +# SPDX-License-Identifier: LicenseRef-MIT-TQ
> +
> +{config, lib, pkgs, ...}:

```suggestion
{ config, lib, pkgs, ... }:
```
