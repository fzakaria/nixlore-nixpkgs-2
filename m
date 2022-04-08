From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: add an option loadCredential
Date: Fri, 08 Apr 2022 01:15:44 +0000
Message-ID: <164135.rc845665891@nixpkgs.nixlore.dev>
In-Reply-To: <164135.patch.7c9d130b43e1@nixpkgs.nixlore.dev>
References: <164135@nixpkgs.nixlore.dev> <164135.patch.7c9d130b43e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164135#discussion_r845665891
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/dendrite.nix b/nixos/modules/services/misc/dendrite.nix
> @@ -89,7 +103,7 @@ in
>            };
>            private_key = lib.mkOption {
>              type = lib.types.path;
> -            example = "${workingDir}/matrix_key.pem";
> +            example = "/$CREDENTIALS_DIRECTORY/private_key";

```suggestion
            example = "$CREDENTIALS_DIRECTORY/private_key";
```
