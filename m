From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-toolbox: init at 1.27.2.13801
Date: Tue, 07 Mar 2023 18:52:15 +0000
Message-ID: <206288.rc1128400254@nixpkgs.nixlore.dev>
In-Reply-To: <206288.patch.afad573a6d25@nixpkgs.nixlore.dev>
References: <206288@nixpkgs.nixlore.dev> <206288.patch.afad573a6d25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206288#discussion_r1128400254
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jetbrains-toolbox/default.nix b/pkgs/applications/misc/jetbrains-toolbox/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +, makeWrapper
> +, runCommand
> +, appimageTools
> +, patchelf
> +}:
> +let
> +  pname = "jetbrains-toolbox";
> +  version = "1.27.2.13801";

```suggestion
  version = "1.27.3.14493";
```
