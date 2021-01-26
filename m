From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode: fix update script
Date: Tue, 26 Jan 2021 00:00:01 +0000
Message-ID: <110096.rc564124105@nixpkgs.nixlore.dev>
In-Reply-To: <110096.patch.339403c4d658@nixpkgs.nixlore.dev>
References: <110096@nixpkgs.nixlore.dev> <110096.patch.339403c4d658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110096#discussion_r564124105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/update-vscode.sh b/pkgs/applications/editors/vscode/update-vscode.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p curl gnugrep gnused gawk
> +#!nix-shell -i bash -p curl jq gnugrep gnused gawk

```suggestion
#!nix-shell -i bash -p curl jq gnused
```
No longer used.
