From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudPackages: init
Date: Tue, 15 Nov 2022 21:25:52 +0000
Message-ID: <197373.rc1023273020@nixpkgs.nixlore.dev>
In-Reply-To: <197373.patch.3e08eb3449a0@nixpkgs.nixlore.dev>
References: <197373@nixpkgs.nixlore.dev> <197373.patch.3e08eb3449a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197373#discussion_r1023273020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/generate.sh b/pkgs/servers/nextcloud/packages/generate.sh
> @@ -0,0 +1,14 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -I nixpkgs=../../../.. -i bash -p nc4nix
> +
> +set -e
> +set -u
> +set -o pipefail
> +set -x

```suggestion
set -euo pipefail
```

turning on -x by default can quite spam the terminal log.
