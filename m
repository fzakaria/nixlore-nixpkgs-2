From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] common-updater-scripts: fixes
Date: Wed, 29 Sep 2021 14:22:35 +0000
Message-ID: <139913.rc718568856@nixpkgs.nixlore.dev>
In-Reply-To: <139913.patch.8ae7cd8a93ce@nixpkgs.nixlore.dev>
References: <139913@nixpkgs.nixlore.dev> <139913.patch.8ae7cd8a93ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139913#discussion_r718568856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/list-git-tags b/pkgs/common-updater/scripts/list-git-tags
> @@ -1,4 +1,4 @@
> -#! /bin/sh -x
> +#! /bin/sh

```suggestion
#!/usr/bin/env bash
```

or use a nix-shell with git.
