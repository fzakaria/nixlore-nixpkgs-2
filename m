From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.prolog-mode: use trivialBuild
Date: Fri, 19 May 2023 09:44:26 +0000
Message-ID: <232710.rc1198764544@nixpkgs.nixlore.dev>
In-Reply-To: <232710.patch.f5f2c185df3f@nixpkgs.nixlore.dev>
References: <232710@nixpkgs.nixlore.dev> <232710.patch.f5f2c185df3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232710#discussion_r1198764544
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prolog/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prolog/default.nix
> @@ -1,22 +1,18 @@
> [...]
> -    cp $src $out/share/emacs/site-lisp/prolog.el
> -  '';
> -
>    meta = {
>      homepage = "https://bruda.ca/emacs/prolog_mode_for_emacs/";
>      description = "Prolog mode for Emacs";
>      license = lib.licenses.gpl2Plus;
> +    inherit (emacs.meta) platforms;

I think this is the default
https://github.com/NixOS/nixpkgs/blob/03cb41b569da52d2f639e99e1f35cfb89f0ef47e/pkgs/build-support/emacs/generic.nix#L22
