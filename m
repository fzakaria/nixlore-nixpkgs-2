From: "fbergroth" <fbergroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] copier: init at 7.0.1
Date: Tue, 16 Nov 2021 21:00:37 +0000
Message-ID: <145528.rc750658148@nixpkgs.nixlore.dev>
In-Reply-To: <145528.patch.9dd9b48710cc@nixpkgs.nixlore.dev>
References: <145528@nixpkgs.nixlore.dev> <145528.patch.9dd9b48710cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145528#discussion_r750658148
X-GitHub-Login: fbergroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4792,6 +4792,8 @@ in {
>  
>    mkdocs-material-extensions = callPackage ../development/python-modules/mkdocs-material-extensions { };
>  
> +  mkdocs-mermaid2-plugin = callPackage ../development/python-modules/mkdocs2-mermaid2-plugin { };

`mkdocs2` in `mkdocs2-mermaid2-plugin` looks like a typo
