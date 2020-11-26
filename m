From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Migrated QT doc section to commonmark
Date: Thu, 26 Nov 2020 19:26:25 +0000
Message-ID: <105004.rc531199064@nixpkgs.nixlore.dev>
In-Reply-To: <105004.rc530920788@nixpkgs.nixlore.dev>
References: <105004@nixpkgs.nixlore.dev> <105004.rc530920788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105004#discussion_r531199064
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/qt.section.md b/doc/languages-frameworks/qt.section.md
> @@ -0,0 +1,113 @@
> [...]
> +
> +There are primarily two problems which the Qt infrastructure is designed to address: ensuring consistent versioning of all dependencies and finding dependencies at runtime.
> +
> +**Nix expression for a Qt package (default.nix)**
> +
> +```nix
> +{ mkDerivation, lib, qtbase }: #1
> +mkDerivation { #2

In https://github.com/NixOS/nixpkgs/pull/105036 I introduce Sphinx + MyST as CommonMark implementation. That way, we can fall back to rST and have at least a bit more possibilities. Unfortunately, rST does not support callouts, however see https://stackoverflow.com/questions/997428/how-to-write-callouts-using-restructured-text for reStructuredText.
