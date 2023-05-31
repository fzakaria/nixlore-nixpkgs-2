From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests: Add test for VS Code - Remote SSH
Date: Wed, 31 May 2023 15:30:42 +0000
Message-ID: <207646.rc1211911298@nixpkgs.nixlore.dev>
In-Reply-To: <207646.rc1211794453@nixpkgs.nixlore.dev>
References: <207646@nixpkgs.nixlore.dev> <207646.rc1211794453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207646#discussion_r1211911298
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/update-vscode.sh b/pkgs/applications/editors/vscode/update-vscode.sh
> @@ -14,15 +14,37 @@ if [ ! -f "$ROOT/vscode.nix" ]; then
> [...]
>  fi
>  
> +NIXPKGS_ROOT="$(git rev-parse --show-toplevel)"
> +
> +if [ ! -f "$NIXPKGS_ROOT/nixos/tests/vscode-remote-ssh.nix" ]; then
> +  echo "ERROR: cannot find nixos/tests/vscode-remote-ssh.nix"
> +  exit 1
> +fi

Fixed :+1:
