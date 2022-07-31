From: "keksbg" <keksbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Sun, 31 Jul 2022 07:29:03 +0000
Message-ID: <181723.rc933939976@nixpkgs.nixlore.dev>
In-Reply-To: <181723.rc933914214@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.rc933914214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r933939976
X-GitHub-Login: keksbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dwarfs/default.nix b/pkgs/tools/filesystems/dwarfs/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    # dwarfs
> +    boost
> +    fmt_8
> +    fuse3
> +    libarchive
> +    lz4
> +    xxHash
> +    xz

I'm not sure exactly which dependency(ies) you were talking about, but I tried out each one and cut down on the ones we did not need. Thanks for reminding me to do that.
