From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.formulahendry.terminal: init at 0.0.10
Date: Sat, 18 Sep 2021 00:32:21 +0000
Message-ID: <138344.rc711411810@nixpkgs.nixlore.dev>
In-Reply-To: <138344.rc711410799@nixpkgs.nixlore.dev>
References: <138344@nixpkgs.nixlore.dev> <138344.rc711410799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138344#discussion_r711411810
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -646,39 +646,53 @@ let
> [...]
> +          mktplcRef = {
> +            publisher = "formulahendry";
> +            name = "terminal";
> +            version = "0.0.10";
> +            sha256 = "sha256-9hGkD/mWGhwH0ACA3nUD75/XCIi6A8DiDVagfHwPRz4=";
> +          };
> +          meta = {
> +            license = lib.licenses.mit;

I cannot found them too... But I noticed these issues:
https://github.com/formulahendry/vscode-terminal/issues/32
https://github.com/formulahendry/vscode-auto-rename-tag/issues/553
and I assume the license is mit...
