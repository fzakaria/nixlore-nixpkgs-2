From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webex: init at version 41.7.0.19440
Date: Mon, 12 Jul 2021 22:49:22 +0000
Message-ID: <129851.rc668306537@nixpkgs.nixlore.dev>
In-Reply-To: <129851.patch.29d6b2257a6e@nixpkgs.nixlore.dev>
References: <129851@nixpkgs.nixlore.dev> <129851.patch.29d6b2257a6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129851#discussion_r668306537
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webex/update.sh b/pkgs/applications/networking/instant-messengers/webex/update.sh
> @@ -0,0 +1,8 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq
> +
> +set -euo pipefail
> +
> +CLIENT_UPGRADE_URL="https://client-upgrade-a.wbx2.com/client-upgrade/api/v1/webexteamsdesktop/upgrade/@me?r=AC805C72-1377-4FE6-B272-1FB4417B50B7&channel=blue&model=ubuntu"

```suggestion
CLIENT_UPGRADE_URL="https://client-upgrade-a.wbx2.com/client-upgrade/api/v1/webexteamsdesktop/upgrade/@me?channel=blue&model=ubuntu"
```
