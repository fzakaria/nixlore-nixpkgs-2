From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests: Add test for VS Code - Remote SSH
Date: Mon, 27 Mar 2023 12:09:50 +0000
Message-ID: <207646.rc1149219001@nixpkgs.nixlore.dev>
In-Reply-To: <207646.patch.8bf8b8fd68b6@nixpkgs.nixlore.dev>
References: <207646@nixpkgs.nixlore.dev> <207646.patch.8bf8b8fd68b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207646#discussion_r1149219001
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/update-vscode.sh b/pkgs/applications/editors/vscode/update-vscode.sh
> @@ -14,15 +14,37 @@ if [ ! -f "$ROOT/vscode.nix" ]; then
>    exit 1
>  fi
>  
> +NIXPKGS_ROOT="$(dirname $(dirname $(dirname $(dirname $ROOT))))"

```suggestion
NIXPKGS_ROOT="$(dirname $(dirname $(dirname $(dirname $ROOT))))"
```

Try:
> NIXPKGS_PATH="$(git rev-parse --show-toplevel)"
