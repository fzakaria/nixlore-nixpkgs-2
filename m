From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.kalebpace.balena-vscode: init at 0.1.3
Date: Fri, 17 Mar 2023 23:48:34 +0000
Message-ID: <221727.rc1140831685@nixpkgs.nixlore.dev>
In-Reply-To: <221727.rc1140830406@nixpkgs.nixlore.dev>
References: <221727@nixpkgs.nixlore.dev> <221727.rc1140830406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221727#discussion_r1140831685
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1632,6 +1632,21 @@ let
> [...]
> +        mktplcRef = {
> +          name = "balena-vscode";
> +          publisher = "kalebpace";
> +          version = "0.1.3";
> +          sha256 = "sha256-CecEv19nEtnMe0KlCMNBM9ZAjbAVgPNUcZ6cBxHw44M=";
> +        };
> +        meta = with lib; {
> +          description = "Unofficial VS Code extension for use with Balena Cloud";

`changelog` and `downloadPage` are missing in meta.
Please copy from other examples in file as reference.
