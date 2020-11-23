From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: init at 1.2.0-825
Date: Mon, 23 Nov 2020 21:31:00 +0000
Message-ID: <103940.rc529009203@nixpkgs.nixlore.dev>
In-Reply-To: <103940@nixpkgs.nixlore.dev>
References: <103940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103940#discussion_r529009203
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/netcoredbg/format-deps.sh b/pkgs/development/tools/misc/netcoredbg/format-deps.sh
> @@ -0,0 +1,40 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -p gawk nix -i bash
> +
> +# Retrieve sha256 hashes for each dependency in and format fetchNuGet calls
> +echo "" > deps.nix

```suggestion
touch deps.nix
```
