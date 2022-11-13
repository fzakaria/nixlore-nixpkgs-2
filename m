From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marksman: init at 2022-12-28
Date: Sun, 13 Nov 2022 22:40:56 +0000
Message-ID: <193682.rc1020976314@nixpkgs.nixlore.dev>
In-Reply-To: <193682.rc1018286729@nixpkgs.nixlore.dev>
References: <193682@nixpkgs.nixlore.dev> <193682.rc1018286729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193682#discussion_r1020976314
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/marksman/default.nix b/pkgs/development/tools/marksman/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +      to assist you in writing and maintaining your Markdown documents.
> +      Using LSP protocol it provides completion, goto definition,
> +      find references, rename refactoring, diagnostics, and more.
> +      In addition to regular Markdown, it also supports wiki-link-style
> +      references that enable Zettelkasten-like note taking.
> +    '';
> +    homepage = "https://github.com/artempyanykh/marksman";
> +    license = licenses.mit;

> This isn't always upheld in nixpkgs

Yes, because it creates conflicts between packages when installed globally.
