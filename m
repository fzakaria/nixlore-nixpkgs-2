From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUDA in 22.05
Date: Sun, 03 Apr 2022 20:11:47 +0000
Message-ID: <167068.c1086940399@nixpkgs.nixlore.dev>
In-Reply-To: <167068@nixpkgs.nixlore.dev>
References: <167068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167068#issuecomment-1086940399
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we may just need to mark some of these as broken. For example, `chainer` is requesting a truly ancient version of cupy: `cupy>=7.7.0,<8.0.0`. Latest stable cupy is v10.3.0.

cc'ing some maintainers:
* blender: @cillianderoiste @veprbl
* opensubdiv: @edolstra
* cholmod-extra: @jluttine
* python3Packages.chainer: @hyphon81
* python310Packages.caffe: @jb55
