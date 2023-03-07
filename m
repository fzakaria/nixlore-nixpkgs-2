From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-toolbox: init at 1.27.2.13801
Date: Tue, 07 Mar 2023 18:52:37 +0000
Message-ID: <206288.rc1128400769@nixpkgs.nixlore.dev>
In-Reply-To: <206288.patch.afad573a6d25@nixpkgs.nixlore.dev>
References: <206288@nixpkgs.nixlore.dev> <206288.patch.afad573a6d25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206288#discussion_r1128400769
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jetbrains-toolbox/default.nix b/pkgs/applications/misc/jetbrains-toolbox/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +}:
> +let
> +  pname = "jetbrains-toolbox";
> +  version = "1.27.2.13801";
> +  name = "jetbrains-toolbox";
> +  src = fetchzip {
> +    url = "https://download.jetbrains.com/toolbox/jetbrains-toolbox-${version}.tar.gz";
> +    sha256 = "sha256-kgco+ch/TlNGQ53uBHgdOCO4dey23D5aufOzZ/XK7+A=";

```suggestion
    sha256 = "sha256-aK5T95Yg8Us8vkznWlDHnPiPAKiUtlU0Eswl9rD01VY=";
```
