From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookletimposer: add new package
Date: Sat, 04 Jun 2022 18:00:09 +0000
Message-ID: <176272.rc889599992@nixpkgs.nixlore.dev>
In-Reply-To: <176272.patch.4950cb01e533@nixpkgs.nixlore.dev>
References: <176272@nixpkgs.nixlore.dev> <176272.patch.4950cb01e533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176272#discussion_r889599992
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/bookletimposer/default.nix b/pkgs/applications/office/bookletimposer/default.nix
> @@ -0,0 +1,38 @@
> +{ pkgs ? import <nixpkgs> {} }:
> +with pkgs;

```suggestion
{ lib, fetchFromGitLab, python3, intltool, pandoc, gobject-introspection, wrapGAppsHook, gtk3, distutils_extra, pypdf2, pygobject3 }:
```

I'm not sure if I included everything here; this isn't tested, but this is how dependencies are usually passed in nixpkgs.
