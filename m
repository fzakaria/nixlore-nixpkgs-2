From: "sbaudlr" <sbaudlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k40-whisperer: Add desktop item
Date: Sun, 30 Jul 2023 00:16:27 +0000
Message-ID: <245437.rc1278471253@nixpkgs.nixlore.dev>
In-Reply-To: <245437.rc1278418754@nixpkgs.nixlore.dev>
References: <245437@nixpkgs.nixlore.dev> <245437.rc1278418754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245437#discussion_r1278471253
X-GitHub-Login: sbaudlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/k40-whisperer/default.nix b/pkgs/applications/misc/k40-whisperer/default.nix
> @@ -41,19 +54,29 @@ in stdenv.mkDerivation rec {
> [...]
> +
>      mkdir -p $out
>      cp -p * $out
>  
>      mkdir -p $out/bin
>      mkdir -p $out/lib/udev/rules.d
> +    mkdir -p $out/share/icons/hicolor/128x128/apps
> +    mkdir -p "$out/share/applications"

Line 65 wasn't needed, I've removed it
