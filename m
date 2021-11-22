From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Mon, 22 Nov 2021 22:22:11 +0000
Message-ID: <146515.rc754678657@nixpkgs.nixlore.dev>
In-Reply-To: <146515.patch.fb9ee158db8e@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.patch.fb9ee158db8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r754678657
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
> @@ -16,6 +16,7 @@
>    (add-to-list 'package-directory-list "/run/current-system/sw/share/emacs/site-lisp/elpa")
>  
>    ;; optional. use this if you install emacs packages to user profiles (with nix-env)
> +  (add-to-list 'package-directory-list "~/.local/share/profile/nix/share/emacs/site-lisp/elpa")

```suggestion
  (add-to-list 'package-directory-list "~/.local/state/profile/nix/share/emacs/site-lisp/elpa")
```
