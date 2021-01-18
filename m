From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pkgs/tools/compression: cleanup of various packages
Date: Mon, 18 Jan 2021 18:54:21 +0000
Message-ID: <104849.rc559749507@nixpkgs.nixlore.dev>
In-Reply-To: <104849.patch.e42db80fd28e@nixpkgs.nixlore.dev>
References: <104849@nixpkgs.nixlore.dev> <104849.patch.e42db80fd28e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104849#discussion_r559749507
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/pixz/default.nix b/pkgs/tools/compression/pixz/default.nix
> @@ -1,37 +1,35 @@
> [...]
>  
> -  meta = {
> -    inherit version;
> -    description = ''A parallel compressor/decompressor for xz format'';
> -    license = stdenv.lib.licenses.bsd2;
> -    maintainers = [stdenv.lib.maintainers.raskin];
> -    platforms = stdenv.lib.platforms.unix;
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
