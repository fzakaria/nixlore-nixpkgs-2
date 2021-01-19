From: "andyrichardson" <andyrichardson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.msjsdiag.debugger-for-chrome: Init at 4.12.11
Date: Tue, 19 Jan 2021 11:22:48 +0000
Message-ID: <109531.rc560105566@nixpkgs.nixlore.dev>
In-Reply-To: <109531.rc558941185@nixpkgs.nixlore.dev>
References: <109531@nixpkgs.nixlore.dev> <109531.rc558941185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109531#discussion_r560105566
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

>  Also I know about this feature and certain people complain when I use it and I regularly forget to use it.

I hear you dude!

It's taking me a while to clone the repo - it's gonna create some noise but I'll have to create new PRs for now until I get around to cloning the full history.
