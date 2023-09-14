From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Improve overlays section
Date: Thu, 14 Sep 2023 16:51:50 +0000
Message-ID: <255132.rc1326261236@nixpkgs.nixlore.dev>
In-Reply-To: <255132.patch.de2b045fb766@nixpkgs.nixlore.dev>
References: <255132@nixpkgs.nixlore.dev> <255132.patch.de2b045fb766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255132#discussion_r1326261236
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/overlays.chapter.md b/doc/using/overlays.chapter.md
> @@ -2,47 +2,76 @@
> [...]
> 
> -2.  Otherwise, if the Nix path entry `<nixpkgs-overlays>` exists, we look for overlays at that path, as described below.
> +### Applying further overlays on top of an imported Nixpkgs
> 
> -    See the section on `NIX_PATH` in the Nix manual for more details on how to set a value for `<nixpkgs-overlays>.`
> +If you already have an imported Nixpkgs, you can apply further overlays on top using:
> +```nix
> +pkgs.appendOverlays [

does this need to be `pkgs = pkgs.appendOverlays` or does it really stand alone?
