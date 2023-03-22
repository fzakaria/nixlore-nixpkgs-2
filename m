From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vscjava.vscode-gradle: init at 3.12.2022110200
Date: Wed, 22 Mar 2023 23:16:16 +0000
Message-ID: <199157.rc1145503463@nixpkgs.nixlore.dev>
In-Reply-To: <199157.patch.65041d46953f@nixpkgs.nixlore.dev>
References: <199157@nixpkgs.nixlore.dev> <199157.patch.65041d46953f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199157#discussion_r1145503463
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2953,6 +2953,22 @@ let
> [...]
> +          name = "vscjava";
> +          publisher = "vscode-gradle";
> +          version = "3.12.2023032100";
> +          sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
> +        };
> +        meta = {
> +          changelog = "https://marketplace.visualstudio.com/items/vscjava.vscode-gradle/changelog";
> +          description = "Visual Studio Code Extension - visual interface for your Gradle build";

```suggestion
          description = "A Visual Studio Code extension for Gradle build tool";
```
