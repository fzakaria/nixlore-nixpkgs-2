From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/applications: rename name to pname&version part 1
Date: Sun, 07 Nov 2021 00:08:29 +0000
Message-ID: <144949.rc744182554@nixpkgs.nixlore.dev>
In-Reply-To: <144949.patch.fa5e6836400e@nixpkgs.nixlore.dev>
References: <144949@nixpkgs.nixlore.dev> <144949.patch.fa5e6836400e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144949#discussion_r744182554
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/session-management-for-emacs/default.nix b/pkgs/applications/editors/emacs/elisp-packages/session-management-for-emacs/default.nix
> @@ -17,8 +18,8 @@ stdenv.mkDerivation {
>  
>    meta = {
>      /* installation: add to your ~/.emacs
> -       (require 'session)
> -       (add-hook 'after-init-hook 'session-initialize)
> +      (require 'session)

line comments would probably be better here
