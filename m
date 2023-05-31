From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests: Add test for VS Code - Remote SSH
Date: Wed, 31 May 2023 15:30:47 +0000
Message-ID: <207646.rc1211911515@nixpkgs.nixlore.dev>
In-Reply-To: <207646.rc1211793370@nixpkgs.nixlore.dev>
References: <207646@nixpkgs.nixlore.dev> <207646.rc1211793370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207646#discussion_r1211911515
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode-remote.remote-ssh/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode-remote.remote-ssh/default.nix
> @@ -19,42 +18,49 @@ let
>      # Use Node from nixpkgs for NixOS hosts
>      #
>  
> +    set -x

Fixed :+1:
