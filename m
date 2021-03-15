From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misc/vscode-extensions: improve scripts for updating VSC extensions
Date: Mon, 15 Mar 2021 08:52:27 +0000
Message-ID: <113280.rc594148240@nixpkgs.nixlore.dev>
In-Reply-To: <113280.patch.c58e9d3590b9@nixpkgs.nixlore.dev>
References: <113280@nixpkgs.nixlore.dev> <113280.patch.c58e9d3590b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113280#discussion_r594148240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vscode.section.md b/doc/languages-frameworks/vscode.section.md
> @@ -0,0 +1,121 @@
> [...]
> +
> +## Extensions
> +
> +There are two ways of installing VSC extensions through Nix, and you'll typically use both. The first is to install them as [Nix packages](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&query=vscode-extensions). This is especially important for extensions that require external dependencies, such as `vsliveshare`. The second is to install them directly from the VSC marketplace, in the form of a list of attribute sets.
> +
> +Lastly, you can also install extensions imperatively (through the VSC UI) just like you would without Nix. This works best if you're not using NixOS, since, on NixOS, it'll fail for extensions such as `vsliveshare`.
> +
> +The resulting list of extensions can be passed to both `vscodeExtensions` and the `extensions` option from HM. It's recommended to use `vscodeExtensions` though, since the HM option uses an older method of handling extensions, which is not as reliable (see this [issue](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&query=vscode-extensions)).

You did not link the issue but the search page for vscode extensions.
