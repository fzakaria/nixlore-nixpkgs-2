From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.genieai.chatgpt-vscode: init at 0.0.2
Date: Sat, 18 Mar 2023 13:22:50 +0000
Message-ID: <221830.rc1141018873@nixpkgs.nixlore.dev>
In-Reply-To: <221830.rc1141016664@nixpkgs.nixlore.dev>
References: <221830@nixpkgs.nixlore.dev> <221830.rc1141016664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221830#discussion_r1141018873
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1211,6 +1211,23 @@ let
>          };
>        };
>  
> +      gencay.vscode-chatgpt = buildVscodeMarketplaceExtension {
> +        meta = {
> +          changelog = "https://marketplace.visualstudio.com/items/gencay.vscode-chatgpt/changelog";
> +          description = "ChatGPT, GPT-3 and Codex conversations in Visual Studio Code";

NP!

About your suggestion, I prefer to leave it as it is, I copy pasted the description from the homepage of the project.
