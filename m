From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.naumovs.color-highlight: 2.3.0 -> 2.5.0
Date: Fri, 07 Jan 2022 15:14:24 +0000
Message-ID: <153830.rc780328207@nixpkgs.nixlore.dev>
In-Reply-To: <153830.patch.09c8d9e9f3ae@nixpkgs.nixlore.dev>
References: <153830@nixpkgs.nixlore.dev> <153830.patch.09c8d9e9f3ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153830#discussion_r780328207
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -1246,11 +1246,16 @@ let
> [...]
>          };
> -        meta = {
> -          license = lib.licenses.mit;
> +        meta = with lib; {
> +          changelog = "https://marketplace.visualstudio.com/items/naumovs.color-highlight/changelog";
> +          description = "Highlight web colors in your editor";
> +          downloadPage = "https://marketplace.visualstudio.com/items?itemName=naumovs.color-highlight";
> +          homepage = "https://github.com/naumovs/vscode-ext-color-highlight";

I saw a redirect here

```suggestion
          homepage = "https://github.com/enyancc/vscode-ext-color-highlight";
```
