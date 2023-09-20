From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luastatus: init at 0.6.0
Date: Wed, 20 Sep 2023 18:34:11 +0000
Message-ID: <256033.rc1332033821@nixpkgs.nixlore.dev>
In-Reply-To: <256033.patch.3d6d68ea47b0@nixpkgs.nixlore.dev>
References: <256033@nixpkgs.nixlore.dev> <256033.patch.3d6d68ea47b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256033#discussion_r1332033821
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luastatus/package.nix b/pkgs/by-name/lu/luastatus/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    udev
> +    pcre2
> +    pcre
> +    util-linux
> +    libselinux
> +    libsepol
> +    lua5
> +    docutils

Remove the `with xorg` here
