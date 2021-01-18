From: "andyrichardson" <andyrichardson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.msjsdiag.debugger-for-chrome: Init at 4.12.11
Date: Mon, 18 Jan 2021 10:39:49 +0000
Message-ID: <109531.rc559470216@nixpkgs.nixlore.dev>
In-Reply-To: <109531.rc558941185@nixpkgs.nixlore.dev>
References: <109531@nixpkgs.nixlore.dev> <109531.rc558941185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109531#discussion_r559470216
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -389,6 +389,18 @@ let
> [...]
> +        mktplcRef = {
> +          name = "debugger-for-chrome";
> +          publisher = "msjsdiag";
> +          version = "4.12.11";
> +          sha256 = "sha256-9i3TgCFThnFF5ccwzS4ATj5c2Xoe/4tDFGv75jJxeQ4=";
> +        };
> +        meta = {
> +          license = stdenv.lib.licenses.mit;

A minor suggestion to make it easier for folks to contribute in the future without commit history being a blocking issue - PRs can be squashed into a single commit pre-merge and have the commit message set.

![Kapture 2021-01-18 at 10 36 04](https://user-images.githubusercontent.com/10779424/104904555-316bdf00-5979-11eb-87af-5a8b26e24ffc.gif)
