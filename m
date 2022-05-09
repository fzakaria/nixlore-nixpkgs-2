From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Mon, 09 May 2022 18:30:04 +0000
Message-ID: <172136.rc868304213@nixpkgs.nixlore.dev>
In-Reply-To: <172136.patch.c5c42ef1f56a@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev> <172136.patch.c5c42ef1f56a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#discussion_r868304213
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/versions.nix b/pkgs/applications/science/math/mathematica/versions.nix
> @@ -0,0 +1,103 @@
> +{ lib, requireFile }:
> +
> +let versions = [
> +  {
> +    version = "13.0.1";
> +    lang = "en";
> +    language = "English";
> +    sha256 = "3672a920c1b4af1afd480733f6d67665baf8258757dfe59a6ed6d7440cf26dba";

nit: SRI hashes are preferred over sha256
