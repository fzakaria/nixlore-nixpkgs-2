From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speexdsp: fix crashes with easyeffects
Date: Sun, 01 Oct 2023 08:08:03 +0000
Message-ID: <257996.rc1342096187@nixpkgs.nixlore.dev>
In-Reply-To: <257996.rc1341178072@nixpkgs.nixlore.dev>
References: <257996@nixpkgs.nixlore.dev> <257996.rc1341178072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257996#discussion_r1342096187
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/speexdsp/default.nix b/pkgs/development/libraries/speexdsp/default.nix
> @@ -1,25 +1,21 @@
> [...]
> 
>    outputs = [ "out" "dev" "doc" ];
> 
>    nativeBuildInputs = [ autoreconfHook pkg-config ];
> -  buildInputs = [ fftw ];
> 
> -  configureFlags = [
> -    "--with-fft=gpl-fftw3"

done
