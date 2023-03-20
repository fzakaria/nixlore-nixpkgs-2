From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.genieai.chatgpt-vscode: init at 0.0.2
Date: Mon, 20 Mar 2023 12:27:11 +0000
Message-ID: <221830.rc1142038114@nixpkgs.nixlore.dev>
In-Reply-To: <221830.patch.89b4b811419f@nixpkgs.nixlore.dev>
References: <221830@nixpkgs.nixlore.dev> <221830.patch.89b4b811419f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221830#discussion_r1142038114
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1242,6 +1242,23 @@ let
> [...]
>        };
>  
> +      genieai.chatgpt-vscode = buildVscodeMarketplaceExtension {
> +        meta = {
> +          changelog = "https://marketplace.visualstudio.com/items/genieai.chatgpt-vscode/changelog";
> +          description = "A Visual Studio Code extension to support ChatGPT, GPT-3 and Codex conversations";
> +          downloadPage = "https://marketplace.visualstudio.com/items?itemName=genieai.chatgpt-vscode";
> +          homepage = "https://github.com/ai-genie/chatgpt-vscode.git";

```suggestion
          homepage = "https://github.com/ai-genie/chatgpt-vscode";
```
