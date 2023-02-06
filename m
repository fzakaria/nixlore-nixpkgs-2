From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lsp-bridge: init at 20230104
Date: Mon, 06 Feb 2023 21:44:24 +0000
Message-ID: <209652.rc1097952726@nixpkgs.nixlore.dev>
In-Reply-To: <209652.patch.dd285ece26cf@nixpkgs.nixlore.dev>
References: <209652@nixpkgs.nixlore.dev> <209652.patch.dd285ece26cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209652#discussion_r1097952726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +let
> +  rev = "7dfeeb640d14697755e2ac7997af0ec6c413197f";
> +  python = python3.withPackages (ps: with ps; [ epc orjson sexpdata six ]);
> +in trivialBuild {
> +  pname = "lsp-bridge";
> +  version = "20230104";
> +
> +  commit = rev;

Is that used by emacs? Does not look like to me https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/emacs/trivial.nix
