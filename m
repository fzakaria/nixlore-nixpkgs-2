From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roomeqwizard: init at 5.20.4
Date: Wed, 10 Nov 2021 09:56:49 +0000
Message-ID: <145322.rc746427505@nixpkgs.nixlore.dev>
In-Reply-To: <145322.patch.96d3ab5d5ca3@nixpkgs.nixlore.dev>
References: <145322@nixpkgs.nixlore.dev> <145322.patch.96d3ab5d5ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145322#discussion_r746427505
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/roomeqwizard/default.nix b/pkgs/applications/audio/roomeqwizard/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  };
> +
> +  updateScript = writers.writeBash "${pname}-update.sh" ''
> +    set -euo pipefail
> +
> +    PATH=${
> +      lib.makeBinPath [ curl common-updater-scripts nixfmt nix coreutils perl ]
> +    }

```suggestion
    PATH=${lib.makeBinPath [ curl common-updater-scripts nixfmt nix coreutils perl ]}
```
