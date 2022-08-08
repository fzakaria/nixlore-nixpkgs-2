From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vscode-extensions.2gua.rainbow-brackets: init at 0.0.6
Date: Mon, 08 Aug 2022 17:07:02 +0000
Message-ID: <185684.rc940470790@nixpkgs.nixlore.dev>
In-Reply-To: <185684.patch.06009040d319@nixpkgs.nixlore.dev>
References: <185684@nixpkgs.nixlore.dev> <185684.patch.06009040d319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185684#discussion_r940470790
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1861,6 +1876,22 @@ let
> [...]
> +          name = "Data Preview";
> +          publisher = "Random Fractal Inc";
> +          version = "2.3.0";
> +          shar256 = "DaI1/6IMQ44HrBM9tc04DGZmdlLdk1lVVMkMCa6cMHA=";
> +        };
> +        meta = with lib; {
> +          changelog = "https://github.com/RandomFractals/vscode-data-preview/blob/master/CHANGELOG.md";
> +          description = "Data preview for mulitple file extensions";

```suggestion
          description = "A VS Code extension for data preview supporting multiple file extensions";
```
