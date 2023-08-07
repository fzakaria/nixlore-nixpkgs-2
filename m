From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs: update to 29.1
Date: Mon, 07 Aug 2023 02:30:40 +0000
Message-ID: <247357.rc1285325703@nixpkgs.nixlore.dev>
In-Reply-To: <247357.patch.2160abc3eddb@nixpkgs.nixlore.dev>
References: <247357@nixpkgs.nixlore.dev> <247357.patch.2160abc3eddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247357#discussion_r1285325703
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31033,6 +31033,12 @@ with pkgs;
>      emacs29-macport
>    ;
>  
> +  #
> +  # Warning: Emacs 29.1 is not compatible with many packages (including but not
> +  # limited to Elisp ones)and also; therefore, the default version will be kept
> +  # at 28.
> +  # Link documenting the issue: https://github.com/NixOS/nixpkgs/issues/247627

❤️
