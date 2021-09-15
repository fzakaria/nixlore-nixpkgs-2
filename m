From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: save as root fixed
Date: Wed, 15 Sep 2021 07:49:57 +0000
Message-ID: <137912.rc708929985@nixpkgs.nixlore.dev>
In-Reply-To: <137912.patch.ecf4ca4c2363@nixpkgs.nixlore.dev>
References: <137912@nixpkgs.nixlore.dev> <137912.patch.ecf4ca4c2363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137912#discussion_r708929985
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -108,6 +111,30 @@ let
>        )
>      '';
>  
> +    # See https://github.com/NixOS/nixpkgs/issues/49643#issuecomment-873853897
> +    postPatch = ''
> +      # PATCHING RUN AS SUDO
> +      # --------------------
> +      # where to find the node.js librar .asar was described here https://github.com/NixOS/nixpkgs/issues/76526#issuecomment-569131432

```suggestion
      # where to find the node.js library .asar was described here https://github.com/NixOS/nixpkgs/issues/76526#issuecomment-569131432
```
