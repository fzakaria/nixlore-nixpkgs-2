From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add find and findSuffix to lib.filesystem
Date: Mon, 29 Aug 2022 09:46:00 +0000
Message-ID: <188354.rc957105224@nixpkgs.nixlore.dev>
In-Reply-To: <188354.rc957091322@nixpkgs.nixlore.dev>
References: <188354@nixpkgs.nixlore.dev> <188354.rc957091322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188354#discussion_r957105224
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -54,4 +54,44 @@
> [...]
>  
> +  # findSuffix: String -> Path -> [ Path ]
> +  #
> +  # Given a suffix and directory, return a filtered list containing the full
> +  # path to all files matching the given suffix recursively.
> +  #
> +  # Example:
> +  #   findSuffix ".h" "${glibc.dev}/include/protocols"

Alright, I've done that. I've also shortened the list to a simple `foo.h` example since this is now more simple and generic and not encouraging IFD.
