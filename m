From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: amdvlk
Date: Thu, 23 Mar 2023 07:07:58 +0000
Message-ID: <216294.c1480698218@nixpkgs.nixlore.dev>
In-Reply-To: <216294@nixpkgs.nixlore.dev>
References: <216294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216294#issuecomment-1480698218
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> final: prev: {
>   pkgsi686Linux = prev.pkgsi686Linux.extend (pfinal: pprev: {
>     directx-shader-compiler = pprev.directx-shader-compiler.override {stdenv = pfinal.gcc11Stdenv;}
>   });
>  }

@mpasternacki 's overlay is working however
