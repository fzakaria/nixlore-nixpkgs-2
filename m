From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.genieai.chatgpt-vscode: init at 0.0.2
Date: Sat, 18 Mar 2023 12:52:36 +0000
Message-ID: <221830.rc1141014128@nixpkgs.nixlore.dev>
In-Reply-To: <221830.patch.89b4b811419f@nixpkgs.nixlore.dev>
References: <221830@nixpkgs.nixlore.dev> <221830.patch.89b4b811419f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221830#discussion_r1141014128
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1211,6 +1211,23 @@ let
> [...]
> +      gencay.vscode-chatgpt = buildVscodeMarketplaceExtension {
> +        meta = with lib; {
> +          changelog = "https://marketplace.visualstudio.com/items/gencay.vscode-chatgpt/changelog";
> +          description = "ChatGPT, GPT-3 and Codex conversations in Visual Studio Code";
> +          downloadPage = "https://marketplace.visualstudio.com/items?itemName=gencay.vscode-chatgpt";
> +          homepage = "https://github.com/gencay/vscode-chatgpt";
> +          license = licenses.isc;
> +          maintainers = with maintainers; [ drupol ];

```suggestion
          maintainers = lib.maintainers.drupol;
```
