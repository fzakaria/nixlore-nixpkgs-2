From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Sun, 23 May 2021 15:49:35 +0000
Message-ID: <121583.rc637565613@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#discussion_r637565613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/nix-prefetch-vscode-mktplc/nix-prefetch-vscode-mktplc b/pkgs/misc/vscode-extensions/nix-prefetch-vscode-mktplc/nix-prefetch-vscode-mktplc
> @@ -0,0 +1,94 @@
> +#!/bin/sh

```suggestion
#!/usr/bin/env bash
```

/bin/sh is bash on NixOS and something else on most other distros.
