From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vscode-extensions.vadimcn.vscode-lldb: 1.5.3 -> 1.6.1 and refactor
Date: Thu, 04 Feb 2021 17:42:27 +0000
Message-ID: <101179.rc570419235@nixpkgs.nixlore.dev>
In-Reply-To: <101179.patch.1646652b4a09@nixpkgs.nixlore.dev>
References: <101179@nixpkgs.nixlore.dev> <101179.patch.1646652b4a09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101179#discussion_r570419235
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/vscode-lldb/update.sh b/pkgs/misc/vscode-extensions/vscode-lldb/update.sh
> @@ -0,0 +1,35 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p git jq nix-prefetch

```suggestion
#!nix-shell -i bash -p jq nix-prefetch
```
