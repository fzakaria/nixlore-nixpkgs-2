From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lfimg: init at 87b1f6b
Date: Thu, 24 Mar 2022 16:02:55 +0000
Message-ID: <165544.rc834476174@nixpkgs.nixlore.dev>
In-Reply-To: <165544.patch.e3b94d297724@nixpkgs.nixlore.dev>
References: <165544@nixpkgs.nixlore.dev> <165544.patch.e3b94d297724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165544#discussion_r834476174
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/epub-thumbnailer/default.nix b/pkgs/tools/graphics/epub-thumbnailer/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, python3Packages, fetchFromGitHub }:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "epub-thumbnailer";
> +  version = "486111b";

Can you change these from commit sha to `unstable-0000-00-00` (fill in the commit date) and use a full sha for the rev
