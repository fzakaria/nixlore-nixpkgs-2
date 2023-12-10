From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Add `nixos-rebuild repl`
Date: Sun, 10 Dec 2023 05:19:49 +0000
Message-ID: <242539.rc1421686314@nixpkgs.nixlore.dev>
In-Reply-To: <242539.rc1257570846@nixpkgs.nixlore.dev>
References: <242539@nixpkgs.nixlore.dev> <242539.rc1257570846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242539#discussion_r1421686314
X-GitHub-Login: roberth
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

`:lf` behaves different from `:l`, and taken together I consider it to be quite broken, yes.
- https://github.com/NixOS/nix/issues/8753
