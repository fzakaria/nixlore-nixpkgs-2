From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build offline documentation of python3.pkgs.pydantic
Date: Mon, 30 May 2022 14:55:37 +0000
Message-ID: <175349.rc884911056@nixpkgs.nixlore.dev>
In-Reply-To: <175349.rc884365952@nixpkgs.nixlore.dev>
References: <175349@nixpkgs.nixlore.dev> <175349.rc884365952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175349#discussion_r884911056
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5375,6 +5377,7 @@ in {
>    mkdocs-material-extensions = callPackage ../development/python-modules/mkdocs-material/mkdocs-material-extensions.nix { };
>    mkdocs-minify = callPackage ../development/python-modules/mkdocs-minify { };
>    mkdocs-redirects = callPackage ../development/python-modules/mkdocs-redirects { };
> +  mkdocs-exclude = callPackage ../development/python-modules/mkdocs-exclude { };

Okay.
