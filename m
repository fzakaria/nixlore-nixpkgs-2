From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numworks-epsilon: 15.3.2 -> 15.5.0
Date: Wed, 12 May 2021 21:02:59 +0000
Message-ID: <122760.rc631399946@nixpkgs.nixlore.dev>
In-Reply-To: <122760.r658380170@nixpkgs.nixlore.dev>
References: <122760@nixpkgs.nixlore.dev> <122760.r658380170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122760#discussion_r631399946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/numworks-epsilon/update.sh b/pkgs/applications/science/math/numworks-epsilon/update.sh
> @@ -0,0 +1,6 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq common-updater-scripts
> +
> +latestVersion=$(curl https://api.github.com/repos/numworks/epsilon/tags | jq -r '.[] | .name' | sort --version-sort | tail -1)
> +
> +update-source-version numworks-epsilon "$latestVersion"

```suggestion
```
