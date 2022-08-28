From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.svelte.svelte-vscode: 105.3.0 -> 105.21.0
Date: Sun, 28 Aug 2022 09:37:14 +0000
Message-ID: <188294.rc956698518@nixpkgs.nixlore.dev>
In-Reply-To: <188294.patch.bd56129fbaea@nixpkgs.nixlore.dev>
References: <188294@nixpkgs.nixlore.dev> <188294.patch.bd56129fbaea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188294#discussion_r956698518
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2285,11 +2285,16 @@ let
> [...]
>          };
>          meta = {
> +          changelog = "https://github.com/sveltejs/language-tools/releases";
> +          description = "Svelte language support for VS Code";
> +          downloadPage = "https://marketplace.visualstudio.com/items?itemName=svelte.svelte-vscode";
> +          homepage = "https://github.com/sveltejs/language-tools#readme";
>            license = lib.licenses.mit;
> +          maintainers = with maintainers; [ fabianhauser ];

```suggestion
          maintainers = with lib.maintainers; [ fabianhauser ];
```
