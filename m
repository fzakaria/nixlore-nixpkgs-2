From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.firefox-devtools.vscode-firefox-debug: init at 2.9.8
Date: Tue, 02 Aug 2022 13:44:50 +0000
Message-ID: <183826.rc935615392@nixpkgs.nixlore.dev>
In-Reply-To: <183826.patch.9701ad339948@nixpkgs.nixlore.dev>
References: <183826@nixpkgs.nixlore.dev> <183826.patch.9701ad339948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183826#discussion_r935615392
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -958,6 +958,23 @@ let
> [...]
> +          name = "vscode-firefox-debug";
> +          publisher = "firefox-devtools";
> +          version = "2.9.8";
> +          sha256 = "sha256-MCL562FPgEfhUM1KH5LMl7BblbjIkQ4UEwB67RlO5Mk=";
> +        };
> +        meta = with lib; {
> +          changelog = "https://marketplace.visualstudio.com/items/firefox-devtools.vscode-firefox-debug/changelog";
> +          description = "Debug your web application or browser extension in Firefox";

```suggestion
          description = "A Visual Studio Code extension for debugging web applications and browser extensions in Firefox";
```
