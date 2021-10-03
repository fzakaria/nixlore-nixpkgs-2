From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: clean up defaults and examples
Date: Sun, 03 Oct 2021 12:48:17 +0000
Message-ID: <136909.rc720824090@nixpkgs.nixlore.dev>
In-Reply-To: <136909.patch.2ddc335e6f32@nixpkgs.nixlore.dev>
References: <136909@nixpkgs.nixlore.dev> <136909.patch.2ddc335e6f32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136909#discussion_r720824090
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitit.nix b/nixos/modules/services/misc/gitit.nix
> @@ -665,9 +665,9 @@ in
> [...]
>        path = with pkgs; [ curl ]
>               ++ optional cfg.pdfExport texlive.combined.scheme-basic
> -	     ++ optional (cfg.repositoryType == "darcs") darcs
> -	     ++ optional (cfg.repositoryType == "mercurial") mercurial
> -	     ++ optional (cfg.repositoryType == "git") git;
> +         ++ optional (cfg.repositoryType == "darcs") darcs
> +         ++ optional (cfg.repositoryType == "mercurial") mercurial
> +         ++ optional (cfg.repositoryType == "git") git;

Seems like your editor got rid of the tabs. This is a good thing, but the indentation isn't quite right anymore. Same further down in the file.
