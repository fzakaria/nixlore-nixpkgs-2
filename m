From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] replay-io: init at 20220516-372662e7c79d-a9c63f38ea9b, replay-node-cli: init at 20220506-096c12cb47eb-a1d05f422dff
Date: Tue, 26 Apr 2022 00:38:45 +0000
Message-ID: <166813.rc858127040@nixpkgs.nixlore.dev>
In-Reply-To: <166813.patch.9668f99fa2d4@nixpkgs.nixlore.dev>
References: <166813@nixpkgs.nixlore.dev> <166813.patch.9668f99fa2d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166813#discussion_r858127040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/replay-io/update.sh b/pkgs/development/tools/replay-io/update.sh
> @@ -0,0 +1,31 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq gnused
> +
> +set -euxo pipefail

```suggestion
set -euo pipefail
```
