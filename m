From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: 27.2 -> 28.1
Date: Thu, 14 Apr 2022 12:57:22 +0000
Message-ID: <168076.rc850416593@nixpkgs.nixlore.dev>
In-Reply-To: <168076.rc850021430@nixpkgs.nixlore.dev>
References: <168076@nixpkgs.nixlore.dev> <168076.rc850021430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168076#discussion_r850416593
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25441,10 +25441,11 @@ with pkgs;
>  
>    em = callPackage ../applications/editors/em { };
>  
> -  emacs = emacs27;
> -  emacs-nox = emacs27-nox;
> +  emacs = emacs28;
> +  emacsNativeComp = emacs28NativeComp;

Done.
