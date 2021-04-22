From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] zoom-us: 5.6.13632.0328 -> 5.6.16775.0418
Date: Thu, 22 Apr 2021 14:59:18 +0000
Message-ID: <120038.c824918057@nixpkgs.nixlore.dev>
In-Reply-To: <120038@nixpkgs.nixlore.dev>
References: <120038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120038#issuecomment-824918057
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's broken. Why did this get merged?!

```
$ nix-build channel:nixos-20.09 -A zoom-us
these derivations will be built:
  /nix/store/3ryxkdkw12nsdh5wlph9lzqfmj2xyny2-zoom-5.6.16775.0418.drv
building '/nix/store/3ryxkdkw12nsdh5wlph9lzqfmj2xyny2-zoom-5.6.16775.0418.drv'...
unpacking sources
variable $src or $srcs should point to the source
builder for '/nix/store/3ryxkdkw12nsdh5wlph9lzqfmj2xyny2-zoom-5.6.16775.0418.drv' failed with exit code 1

```
