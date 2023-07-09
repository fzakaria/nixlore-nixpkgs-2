From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Add `nixos-rebuild repl`
Date: Sun, 09 Jul 2023 23:53:30 +0000
Message-ID: <242539.rc1257570846@nixpkgs.nixlore.dev>
In-Reply-To: <242539.patch.0e062cb692c3@nixpkgs.nixlore.dev>
References: <242539@nixpkgs.nixlore.dev> <242539.patch.0e062cb692c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242539#discussion_r1257570846
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/changing-config.chapter.md b/nixos/doc/manual/installation/changing-config.chapter.md
> @@ -55,6 +55,14 @@ which causes the new configuration (and previous ones created using
> [...]
>  
> +A repl, or read-eval-print loop, is also available. You can inspect your configuration and use the Nix language with
> +
> +```ShellSession
> +# nixos-rebuild repl
> +```
> +
> +Your configuration is loaded into the `config` variable. Use tab for autocompletion, use the `:r` command to reload the configuration files. See `:?` or [`nix repl` in the Nix manual](https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-repl.html) to learn more.

Either I do not understand how ``:r`` is supposed to work or it is broken. For me it just clears the loaded variables and loads --file again and totally ignored ``:lf``.
