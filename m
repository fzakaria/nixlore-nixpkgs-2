From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhallPackages.Prelude: v20.0.0 -> v20.1.0
Date: Thu, 28 Jan 2021 14:36:01 +0000
Message-ID: <111015.rc566141746@nixpkgs.nixlore.dev>
In-Reply-To: <111015.patch.59cc72abc32a@nixpkgs.nixlore.dev>
References: <111015@nixpkgs.nixlore.dev> <111015.patch.59cc72abc32a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111015#discussion_r566141746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/dhall-modules/Prelude.nix b/pkgs/development/dhall-modules/Prelude.nix
> @@ -1,11 +1,11 @@
> -{ buildDhallGitHubPackage }:
> +{ lib, buildDhallGitHubPackage }:

I think lib is unused.
