From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] glibc: 2.33-108 -> 2.34-115
Date: Sun, 27 Feb 2022 11:09:41 +0000
Message-ID: <133431.rc815423938@nixpkgs.nixlore.dev>
In-Reply-To: <133431.rc805338921@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev> <133431.rc805338921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431#discussion_r815423938
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
> @@ -92,6 +92,7 @@ stdenv.mkDerivation rec {
>      "--disable-shared" "--enable-static"
>      "--with-system-zlib"
>      "--with-system-readline"
> +    "--disable-sim"

In fact I can now compile `gdb` on this branch without this patch.... I'll push the change with the next batch of changes :)
