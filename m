From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.38 -> 2.39
Date: Fri, 02 Sep 2022 07:34:06 +0000
Message-ID: <185297.rc961375053@nixpkgs.nixlore.dev>
In-Reply-To: <185297.rc953138020@nixpkgs.nixlore.dev>
References: <185297@nixpkgs.nixlore.dev> <185297.rc953138020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185297#discussion_r961375053
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/libbfd.nix b/pkgs/development/tools/misc/binutils/libbfd.nix
> @@ -0,0 +1,55 @@
> [...]
> +  patches = binutils-unwrapped.patches ++ [
> +    ./build-components-separately.patch
> +  ];
> +
> +  # We just want to build libbfd
> +  postPatch = ''
> +    cd bfd
> +  '';

I think Sandro means cd $sourceRoot
