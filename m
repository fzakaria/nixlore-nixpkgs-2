From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oathToolkit: 2.6.6 -> 2.6.7
Date: Thu, 03 Jun 2021 15:10:33 +0000
Message-ID: <121491.rc644878535@nixpkgs.nixlore.dev>
In-Reply-To: <121491.patch.9da90bfa87ef@nixpkgs.nixlore.dev>
References: <121491@nixpkgs.nixlore.dev> <121491.patch.9da90bfa87ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121491#discussion_r644878535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/oath-toolkit/update.sh b/pkgs/tools/security/oath-toolkit/update.sh
> @@ -0,0 +1,50 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i dash -p curl dash git nix

```suggestion
#!nix-shell -i bash -p curl git gnugrep nix
```

bash is the default shell used by nix. No reason to use dash.
