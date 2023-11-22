From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Microsoft Intune
Date: Wed, 22 Nov 2023 19:17:02 +0000
Message-ID: <221628.rc1402604080@nixpkgs.nixlore.dev>
In-Reply-To: <221628.patch.295a32a6b18d@nixpkgs.nixlore.dev>
References: <221628@nixpkgs.nixlore.dev> <221628.patch.295a32a6b18d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221628#discussion_r1402604080
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/intune.nix b/nixos/modules/services/security/intune.nix
> @@ -0,0 +1,32 @@
> +{ config
> +, pkgs
> +, lib
> +, ...
> +}:
> +with lib; let

```suggestion
let
```

`with lib` shouldn't be used this widely
