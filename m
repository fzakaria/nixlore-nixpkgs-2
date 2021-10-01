From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.davidlday.languagetool-linter: init at 0.18.0
Date: Fri, 01 Oct 2021 19:49:10 +0000
Message-ID: <140190.rc720502282@nixpkgs.nixlore.dev>
In-Reply-To: <140190.patch.cfcabdb26887@nixpkgs.nixlore.dev>
References: <140190@nixpkgs.nixlore.dev> <140190.patch.cfcabdb26887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140190#discussion_r720502282
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -406,6 +406,23 @@ let
> [...]
> +          publisher = "davidlday";
> +          version = "0.18.0";
> +          sha256 = "sha256-AYINgq1BMfh7p4xhwSC2Www6dQvyQAGTA45HJsmMGDg=";
> +        };
> +        meta = with lib; {
> +          description = "LanguageTool integration for VS Code.";
> +          downloadPage =
> +            "https://marketplace.visualstudio.com/items?itemName=davidlday.languagetool-linter";

```suggestion
          description = "LanguageTool integration for VS Code";
          downloadPage = "https://marketplace.visualstudio.com/items?itemName=davidlday.languagetool-linter";
```
