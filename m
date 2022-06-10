From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dt-shell-color-scripts: init at unstable-2022-02-22
Date: Fri, 10 Jun 2022 01:28:41 +0000
Message-ID: <176756.rc894082433@nixpkgs.nixlore.dev>
In-Reply-To: <176756.patch.2ba52d316c66@nixpkgs.nixlore.dev>
References: <176756@nixpkgs.nixlore.dev> <176756.patch.2ba52d316c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176756#discussion_r894082433
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dt-shell-color-scripts/default.nix b/pkgs/tools/misc/dt-shell-color-scripts/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +      repo = "shell-color-scripts";
> +      rev = "fcd013ea2e1ff80e01adbcea9d0eaf9c73db94c0";
> +      sha256 = "sha256-bd3NBf99rCiADUKQb6fzCBDaKBmYaZHcO4qokm/39do=";
> +    };
> +
> +    nativeBuildInputs = [ makeWrapper ];
> +    installPhase = ''
> +      patchShebangs ./colorscript.sh

```suggestion
    runHook preInstall
    
    patchShebangs ./colorscript.sh
```
