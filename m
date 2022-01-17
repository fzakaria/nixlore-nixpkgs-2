From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.socketio-client: init at 0.7.2
Date: Mon, 17 Jan 2022 09:26:26 +0000
Message-ID: <155269.rc785776299@nixpkgs.nixlore.dev>
In-Reply-To: <155269.patch.69373ebac5ac@nixpkgs.nixlore.dev>
References: <155269@nixpkgs.nixlore.dev> <155269.patch.69373ebac5ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155269#discussion_r785776299
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/socketio-client/update.sh b/pkgs/development/python-modules/socketio-client/update.sh
> @@ -0,0 +1,5 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p nix-update
> +set -eu -o pipefail
> +
> +nix-update python3Packages.socketio-client

```suggestion
```
