From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] vscode-extensions.2gua.rainbow-brackets: init at 0.0.6
Date: Tue, 02 Aug 2022 13:42:05 +0000
Message-ID: <183988.rc935612258@nixpkgs.nixlore.dev>
In-Reply-To: <183988.patch.ac10e4f1ce3b@nixpkgs.nixlore.dev>
References: <183988@nixpkgs.nixlore.dev> <183988.patch.ac10e4f1ce3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183988#discussion_r935612258
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -47,6 +47,21 @@ let
> [...]
> +        mktplcRef = {
> +          publisher = "2gua";
> +          name = "Rainbow Brackets";
> +          version = "0.0.6";
> +          sha256 = "3svGVbaxUh/60NywMdWFsL3fSv+kPgt39bGmPVIu6sI=";
> +        };
> +        meta = with lib; {
> +          description = "Provide rainbow colors for the round brackets, the square brackets and the squiggly brackets. This is particularly useful for Lisp or Clojure programmers, and of course, JavaScript, and other programmer";

Description is too long.
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
