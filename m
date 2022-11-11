From: "afreakk" <afreakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trezor-suite: 22.8.2 -> 22.10.3
Date: Fri, 11 Nov 2022 16:49:18 +0000
Message-ID: <199782.c1311939123@nixpkgs.nixlore.dev>
In-Reply-To: <199782@nixpkgs.nixlore.dev>
References: <199782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199782#issuecomment-1311939123
X-GitHub-Login: afreakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this seems to fail now
```
error: builder for '/nix/store/bshyb1vzj31zyilk433fqdrzl1gm8jj8-trezor-suite-22.10.3.drv' failed with exit code 1;
       last 1 log lines:
       > install: cannot stat '/nix/store/mif8y2iixzlq9ndkl2n7sj7knnziv684-trezor-suite-22.10.3-extracted/resources/images/icons/512x512.png': No such file or directory
       For full logs, run 'nix log /nix/store/bshyb1vzj31zyilk433fqdrzl1gm8jj8-trezor-suite-22.10.3.drv'.
```
