From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] glibc: 2.33-108 -> 2.34-115
Date: Sun, 13 Feb 2022 13:56:07 +0000
Message-ID: <133431.rc805338921@nixpkgs.nixlore.dev>
In-Reply-To: <133431.patch.e9187abff193@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev> <133431.patch.e9187abff193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431#discussion_r805338921
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
> @@ -92,6 +92,7 @@ stdenv.mkDerivation rec {
>      "--disable-shared" "--enable-static"
>      "--with-system-zlib"
>      "--with-system-readline"
> +    "--disable-sim"

Perhaps just updating `gdb` is less drastic than disabling `sim` entirely: https://github.com/NixOS/nixpkgs/pull/155233
(and while at it apply https://sourceware.org/pipermail/binutils/2022-February/119742.html)
