From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.lsp-bridge: init at 20230309.554
Date: Tue, 07 Mar 2023 17:44:54 +0000
Message-ID: <219993.rc1128297752@nixpkgs.nixlore.dev>
In-Reply-To: <219993.rc1128114057@nixpkgs.nixlore.dev>
References: <219993@nixpkgs.nixlore.dev> <219993.rc1128114057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219993#discussion_r1128297752
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +    })
> +  ];
> +
> +  packageRequires = [
> +    markdown-mode
> +    posframe
> +    yasnippet
> +  ];

Oh yep, that'd make sense! - but since it'll require it's own new derivation and it's not a hard requirement I'll submit that in another PR.
