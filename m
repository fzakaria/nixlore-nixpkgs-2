From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.msjsdiag.debugger-for-chrome: Init at 4.12.11
Date: Mon, 18 Jan 2021 14:30:56 +0000
Message-ID: <109531.rc559605791@nixpkgs.nixlore.dev>
In-Reply-To: <109531.rc558941185@nixpkgs.nixlore.dev>
References: <109531@nixpkgs.nixlore.dev> <109531.rc558941185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109531#discussion_r559605791
X-GitHub-Login: SuperSandro2000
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

Amending and force pushing should only take a few seconds. Also I know about this feature and certain people complain when I use it and I regularly forget to use it.
