From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lhs2tex: Build user's guide
Date: Sat, 22 Apr 2023 20:38:43 +0000
Message-ID: <227408.rc1174460810@nixpkgs.nixlore.dev>
In-Reply-To: <227408.patch.e60cbf54246d@nixpkgs.nixlore.dev>
References: <227408@nixpkgs.nixlore.dev> <227408.patch.e60cbf54246d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227408#discussion_r1174460810
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -745,6 +745,23 @@ self: super: {
>    inline-c-win32 = dontDistribute super.inline-c-win32;
>    Southpaw = dontDistribute super.Southpaw;
>  
> +  # Add pdflatex to let it build docs (ends up in lhs2tex.doc)
> +  lhs2tex = addBuildTools [

This would fit best in configuration-nix.nix (permanent override).
