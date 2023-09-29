From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbig2dec: 0.19 -> 0.20
Date: Fri, 29 Sep 2023 11:09:05 +0000
Message-ID: <257698.rc1341236154@nixpkgs.nixlore.dev>
In-Reply-To: <257698.patch.c99006196213@nixpkgs.nixlore.dev>
References: <257698@nixpkgs.nixlore.dev> <257698.patch.c99006196213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257698#discussion_r1341236154
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jbig2dec/default.nix b/pkgs/development/libraries/jbig2dec/default.nix
> @@ -2,14 +2,16 @@
> [...]
> -    url = "https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/download/gs9533/${pname}-${version}.tar.gz";
> -    sha256 = "0dwa24kjqyg9hmm40fh048sdxfpnasz43l2rm8wlkw1qbdlpd517";
> +    url = "https://github.com/ArtifexSoftware/jbig2dec/archive/${version}/jbig2dec-${version}.tar.gz";
> +    hash = "sha256-qXBTaaZjOrpTJpNFDsgCxWI5fhuCRmLegJ7ekvZ6/yE=";
>    };
>  
>    postPatch = ''
> +    ./autogen.sh

I think `preConfigure` could be more adequate for this
