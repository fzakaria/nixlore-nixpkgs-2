From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/applications: rename name to pname&version part 1
Date: Sun, 07 Nov 2021 11:04:56 +0000
Message-ID: <144949.rc744240396@nixpkgs.nixlore.dev>
In-Reply-To: <144949.rc744182554@nixpkgs.nixlore.dev>
References: <144949@nixpkgs.nixlore.dev> <144949.rc744182554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144949#discussion_r744240396
X-GitHub-Login: Stunkymonkey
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

like this?
