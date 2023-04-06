From: "arti5an" <arti5an@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mount-zip: init at 1.0.8
Date: Thu, 06 Apr 2023 11:28:35 +0000
Message-ID: <222982.rc1159674548@nixpkgs.nixlore.dev>
In-Reply-To: <222982.rc1159635351@nixpkgs.nixlore.dev>
References: <222982@nixpkgs.nixlore.dev> <222982.rc1159635351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222982#discussion_r1159674548
X-GitHub-Login: arti5an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/mount-zip/default.nix b/pkgs/tools/filesystems/mount-zip/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  nativeBuildInputs = [ boost gcc icu pandoc pkg-config ];
> +  buildInputs = [ fuse libzip ];
> +
> +  makeFlags = [ "prefix=$(out)" ];
> +
> +  meta = with lib; {
> +    inherit (src) homepage;

Added the github page as a string instead - I was probably trying too hard with the metadata stuff. 😉
