From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox does not take advantage of hardware acceleration even when aviable
Date: Fri, 28 Jan 2022 15:13:30 +0000
Message-ID: <157061.c1024315352@nixpkgs.nixlore.dev>
In-Reply-To: <157061@nixpkgs.nixlore.dev>
References: <157061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157061#issuecomment-1024315352
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix shell nixpkgs#libva-utils -c vainfo              
> def-matcher: command not found
> warning: unknown experimental feature 'ca-references'
> libva info: VA-API version 1.13.0
> libva info: Trying to open /run/opengl-driver/lib/dri/radeonsi_drv_video.so
> libva info: Found init function __vaDriverInit_1_13
> libva info: va_openDriver() returns 0

The very first log. I can later attach mine as well, as mine does _also_ load successfully on an Intel CPU but doesn't show that hardware acceleration is enabled. 

__Edit:__ I basically have the same log as you have with the Intel CPU. The only difference is the version as I have another CPU. The encoding/decoding features are also listed. It's just that none of my browsers picks up on them and uses software implementations instead.
