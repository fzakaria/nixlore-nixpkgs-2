From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] broot: 1.3.1 -> 1.4.0
Date: Tue, 11 May 2021 13:48:41 +0000
Message-ID: <122571.rc630184730@nixpkgs.nixlore.dev>
In-Reply-To: <122571.patch.38f289db3308@nixpkgs.nixlore.dev>
References: <122571@nixpkgs.nixlore.dev> <122571.patch.38f289db3308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122571#discussion_r630184730
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/broot/default.nix b/pkgs/tools/misc/broot/default.nix
> @@ -7,30 +7,36 @@
>  , libiconv
>  , zlib
>  , Security
> +, oniguruma
> +, pkg-config
> +, libgit2

Would be nice if this could be kept in order: lib -> stdenv -> library functions -> nativeBuildInputs -> buildInputs.
