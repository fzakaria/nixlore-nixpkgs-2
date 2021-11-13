From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Sat, 13 Nov 2021 20:17:50 +0000
Message-ID: <133984.rc748761678@nixpkgs.nixlore.dev>
In-Reply-To: <133984.patch.2c599ba5d0c4@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev> <133984.patch.2c599ba5d0c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#discussion_r748761678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/update.sh b/pkgs/applications/version-management/sourcehut/update.sh
> @@ -1,8 +1,11 @@
>  #! /usr/bin/env nix-shell
>  #! nix-shell -i bash -p git mercurial common-updater-scripts
> +set -x

```suggestion
set -eoux pipefail
```
