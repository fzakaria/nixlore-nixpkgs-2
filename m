From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: clean up defaults and examples
Date: Sun, 03 Oct 2021 13:09:37 +0000
Message-ID: <136909.rc720826882@nixpkgs.nixlore.dev>
In-Reply-To: <136909.rc720824090@nixpkgs.nixlore.dev>
References: <136909@nixpkgs.nixlore.dev> <136909.rc720824090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136909#discussion_r720826882
X-GitHub-Login: ncfavier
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

I got rid of the tabs myself in https://github.com/NixOS/nixpkgs/pull/136909/commits/e7b8d047791160047bc21b4b6bc6d29394ddbe6d because they were making editorconfig [complain](https://github.com/NixOS/nixpkgs/runs/3778846550). (I think this is because this file was last touched in 2018 but the editorconfig test is more recent)
I'll try and fix the indentation.
