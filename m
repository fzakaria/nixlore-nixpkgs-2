From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ugrep: init at 2.4.1
Date: Sat, 25 Jul 2020 00:47:21 +0000
Message-ID: <93296.rc460342413@nixpkgs.nixlore.dev>
In-Reply-To: <93296.patch.1e5f6f2970b7@nixpkgs.nixlore.dev>
References: <93296@nixpkgs.nixlore.dev> <93296.patch.1e5f6f2970b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93296#discussion_r460342413
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ugrep/default.nix b/pkgs/tools/text/ugrep/default.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
>      sha256 = "16nr7zq4l2si9pfckfinbqnv94hw51z2qcbygc9x81jbjlvg3003";
>    };
>  
> -  buildInputs = [ boost bzip2 lzma lz4 pcre2 zlib ];
> +  buildInputs = [ boost bzip2 lz4 pcre2 xz zlib ];

`lzma` is an alias for `xz`
