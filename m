From: "jD91mZM2" <jD91mZM2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remove me as maintainer
Date: Mon, 01 Mar 2021 11:30:05 +0000
Message-ID: <114676.rc584638365@nixpkgs.nixlore.dev>
In-Reply-To: <114676.rc584335922@nixpkgs.nixlore.dev>
References: <114676@nixpkgs.nixlore.dev> <114676.rc584335922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114676#discussion_r584638365
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scaff/default.nix b/pkgs/development/tools/scaff/default.nix
> @@ -1,26 +1,27 @@
>  { lib, rustPlatform, fetchFromGitLab, pkg-config, openssl }:
>  
> -rustPlatform.buildRustPackage rec {
> -  pname = "scaff";
> -  version = "0.1.2";
> +builtins.trace "scaff is deprecated - replaced by https://gitlab.com/jD91mZM2/inc (not in nixpkgs yet)" (

What's the best way to deprecate a package?
