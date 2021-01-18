From: "andyrichardson" <andyrichardson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.msjsdiag.debugger-for-chrome: Init at 4.12.11
Date: Mon, 18 Jan 2021 10:29:47 +0000
Message-ID: <109531.rc559463918@nixpkgs.nixlore.dev>
In-Reply-To: <109531.rc558941185@nixpkgs.nixlore.dev>
References: <109531@nixpkgs.nixlore.dev> <109531.rc558941185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109531#discussion_r559463918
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

What should the commit name be for this change?

I'd love to amend the previous commit but the last time I tried to commit locally, it took 3 hours (on a fast internet connection w/ ssd) before failing

https://user-images.githubusercontent.com/10779424/104903401-da193f00-5977-11eb-8ffc-f8ed5ec71d2f.png
