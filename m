From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] arrow-cpp: 9.0.1 -> 11.0.0
Date: Fri, 10 Feb 2023 03:50:43 +0000
Message-ID: <213324.c1425136016@nixpkgs.nixlore.dev>
In-Reply-To: <213324@nixpkgs.nixlore.dev>
References: <213324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213324#issuecomment-1425136016
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @veprbl Would you please test if the standard workaround of using `gcc12Stdenv` and passing `-lgcc` to `NIX_LDFLAGS` on aarch64-linux works?
> 
> This looks like quite a rabithole. Are you a user of arrow-cpp on aarch64?

I'm maintaining `python3Packages.pyvista`, which [seems to be affected](https://gist.github.com/f18754a479d225070832cb69e931766f) somehow.
