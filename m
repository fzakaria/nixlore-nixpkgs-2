From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dt-shell-color-scripts: init at 1.0.0
Date: Tue, 07 Jun 2022 02:37:20 +0000
Message-ID: <176537.rc890714488@nixpkgs.nixlore.dev>
In-Reply-To: <176537.patch.1938439de116@nixpkgs.nixlore.dev>
References: <176537@nixpkgs.nixlore.dev> <176537.patch.1938439de116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176537#discussion_r890714488
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dt-shell-color-scripts/default.nix b/pkgs/tools/misc/dt-shell-color-scripts/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +      # https://gitlab.com/dwt1/shell-color-scripts
> +      owner = "dwt1";
> +      repo = "shell-color-scripts";
> +      sha256 = "sha256-bd3NBf99rCiADUKQb6fzCBDaKBmYaZHcO4qokm/39do=";
> +      # have to use revesion because this package has no version tags so I am pinning the latest commit
> +      rev = "fcd013ea2e1ff80e01adbcea9d0eaf9c73db94c0";
> +    };
> +    meta = with lib; {

meta should be the last attribute on derivation.
