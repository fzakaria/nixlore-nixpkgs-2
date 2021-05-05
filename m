From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Universal module for matrix appservices/bridges
Date: Wed, 05 May 2021 06:56:02 +0000
Message-ID: <114419.rc626300609@nixpkgs.nixlore.dev>
In-Reply-To: <114419.rc615410443@nixpkgs.nixlore.dev>
References: <114419@nixpkgs.nixlore.dev> <114419.rc615410443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419#discussion_r626300609
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservices/default.nix b/nixos/modules/services/misc/matrix-appservices/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +
> +        ProtectSystem = "strict";
> +        ProtectHome = true;
> +        ProtectKernelTunables = true;
> +        ProtectKernelModules = true;
> +        ProtectControlGroups = true;
> +
> +        User = "matrix-appservice";

I have done something similar in my own PR, that this superseded :)

https://github.com/NixOS/nixpkgs/pull/110404/files#diff-fa863c4551341a3c7ed8d710febc1af635894ccf8f7e8f83d57a69075fc1dc2cR199-R210
