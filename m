From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ligo-mode: fixup meta
Date: Sat, 22 Apr 2023 16:30:52 +0000
Message-ID: <227647.rc1174435712@nixpkgs.nixlore.dev>
In-Reply-To: <227647.patch.61af8fa09fd9@nixpkgs.nixlore.dev>
References: <227647@nixpkgs.nixlore.dev> <227647.patch.61af8fa09fd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227647#discussion_r1174435712
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/default.nix
> @@ -34,10 +34,10 @@ melpaBuild {
> [...]
>  
> -  meta = with lib; {
> -    description = "A blazingly fast LSP client for Emacs";
> -    homepage = "https://github.com/manateelazycat/lsp-bridge";
> -    license = licenses.gpl3Only;
> -    maintainers = with maintainers; [ ];
> +  meta = {
> +    description = "Emacs mode for LIGO smart-contract language";

The upstream uses "A major mode for editing LIGO source code" https://gitlab.com/ligolang/ligo/-/blob/501abb19d2a6d198801c93b5879f43cb4fcef569/tools/emacs/ligo-mode.el#L2
