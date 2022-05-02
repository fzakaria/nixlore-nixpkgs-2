From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.mingw32.gcc11Stdenv: update mcfgthread patches for gcc-11
Date: Mon, 02 May 2022 08:28:18 +0000
Message-ID: <171147.c1114616905@nixpkgs.nixlore.dev>
In-Reply-To: <171147@nixpkgs.nixlore.dev>
References: <171147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171147#issuecomment-1114616905
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This indeed does fix `wine` build for me when default gcc is switched to 11.  _There are some parallel-make issues as well, but those don't look related and can be worked around by `--cores 1`._
