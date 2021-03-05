From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misc/vscode-extensions: improve scripts for updating VSC extensions
Date: Fri, 05 Mar 2021 19:39:38 +0000
Message-ID: <113280.rc588627002@nixpkgs.nixlore.dev>
In-Reply-To: <113280.rc587418360@nixpkgs.nixlore.dev>
References: <113280@nixpkgs.nixlore.dev> <113280.rc587418360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113280#discussion_r588627002
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vsc.md b/doc/languages-frameworks/vsc.md
> @@ -0,0 +1,191 @@
> [...]
> +    extensions = [ ];
> +  };
> +}
> +```
> +
> +### Extensions Helper
> +
> +The script at `https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/vscode.nix#L28` makes updating marketplace extensions much more convenient. It takes a list of extensions on STDIN and outputs objects that you can paste into your Nix code.

Hm yeah that's a good point I'll take that out
