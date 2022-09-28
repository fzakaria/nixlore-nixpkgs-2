From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slint-lsp: init 0.3.0
Date: Wed, 28 Sep 2022 22:47:02 +0000
Message-ID: <193187.rc982921092@nixpkgs.nixlore.dev>
In-Reply-To: <193187.patch.43d8a46d853a@nixpkgs.nixlore.dev>
References: <193187@nixpkgs.nixlore.dev> <193187.patch.43d8a46d853a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193187#discussion_r982921092
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/slint-lsp/default.nix b/pkgs/development/tools/misc/slint-lsp/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  dontPatchELF = true;
> +
> +  meta = with lib; {
> +    description = "Language Server Protocol (LSP) for Slint UI language";
> +    homepage = "https://slint-ui.com/";
> +    changelog = "https://github.com/slint-ui/slint/blob/v${version}/CHANGELOG.md";
> +    license = with licenses; [ gpl3 ];

https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206
