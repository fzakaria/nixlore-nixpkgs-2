From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.lsp-bridge: init at 20230309.554
Date: Tue, 07 Mar 2023 16:03:48 +0000
Message-ID: <219993.rc1128114057@nixpkgs.nixlore.dev>
In-Reply-To: <219993.patch.861156414d40@nixpkgs.nixlore.dev>
References: <219993@nixpkgs.nixlore.dev> <219993.patch.861156414d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219993#discussion_r1128114057
X-GitHub-Login: jian-lin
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

Could you also add [acm-terminal][1] for terminal support?

Just a suggestion.

[1]: https://github.com/twlz0ne/acm-terminal
