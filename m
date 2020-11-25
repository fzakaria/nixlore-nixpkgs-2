From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pkgs/tools/compression: cleanup of various packages
Date: Wed, 25 Nov 2020 16:33:10 +0000
Message-ID: <104849.rc530503921@nixpkgs.nixlore.dev>
In-Reply-To: <104849.patch.18bbf07a94e4@nixpkgs.nixlore.dev>
References: <104849@nixpkgs.nixlore.dev> <104849.patch.18bbf07a94e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104849#discussion_r530503921
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/pxz/default.nix b/pkgs/tools/compression/pxz/default.nix
> @@ -1,44 +1,34 @@
> [...]
> +    repo = "pxz";
> +    rev = "124382a6d0832b13b7c091f72264f8f3f463070a";
> +    sha256 = "15mmv832iqsqwigidvwnf0nyivxf0y8m22j2szy4h0xr76x4z21m";
>    };
>  
>    buildInputs = [ lzma ];
>  
> -  patches = [ ./_SC_ARG_MAX.patch ];

Same question for this patch.
