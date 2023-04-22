From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ligo-mode: fixup meta
Date: Sat, 22 Apr 2023 16:28:01 +0000
Message-ID: <227647.rc1174435476@nixpkgs.nixlore.dev>
In-Reply-To: <227647.patch.61af8fa09fd9@nixpkgs.nixlore.dev>
References: <227647@nixpkgs.nixlore.dev> <227647.patch.61af8fa09fd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227647#discussion_r1174435476
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/default.nix
> @@ -34,10 +34,10 @@ melpaBuild {
> [...]
> -    description = "A blazingly fast LSP client for Emacs";
> -    homepage = "https://github.com/manateelazycat/lsp-bridge";
> -    license = licenses.gpl3Only;
> -    maintainers = with maintainers; [ ];
> +  meta = {
> +    description = "Emacs mode for LIGO smart-contract language";
> +    homepage = "https://gitlab.com/ligolang/ligo";
> +    license = lib.licenses.gpl3Only;

Seems to be MIT https://gitlab.com/ligolang/ligo/-/blob/dev/LICENSE.md
