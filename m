From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: Updated op-vscode from 1.0.0 to 1.0.1
Date: Wed, 27 Jul 2022 14:37:20 +0000
Message-ID: <182483.rc931146213@nixpkgs.nixlore.dev>
In-Reply-To: <182483.patch.bb939ecf3917@nixpkgs.nixlore.dev>
References: <182483@nixpkgs.nixlore.dev> <182483.patch.bb939ecf3917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182483#discussion_r931146213
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -34,11 +34,16 @@ let
> [...]
> +          version = "1.0.1";
> +          sha256 = "sha256-0SsHf1zZgmrb7oIsRU6Xpa3AvR8bSfANz5ZlRogjiS0=";
>          };
> -        meta = {
> -          license = lib.licenses.mit;
> +        meta = with lib; {
> +          changelog = "https://github.com/1Password/op-vscode/releases";
> +          description = "1Password for VS Code";

```suggestion
          description = "A VSCode extension that integrates your development workflow with 1Password service";
```
