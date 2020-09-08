From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender segfaults on OpenCL render
Date: Tue, 08 Sep 2020 21:53:39 +0000
Message-ID: <97401.c689157164@nixpkgs.nixlore.dev>
In-Reply-To: <97401@nixpkgs.nixlore.dev>
References: <97401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97401#issuecomment-689157164
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I also see the segfault on an rx580 following the repro instructions. It does [seem](https://github.com/RadeonOpenCompute/ROCm/issues/887#issuecomment-688884778) like others have Blender working with ROCm OpenCL, so the crash may well be due to our packaging.

@danieldk did such a nice job cleaning up our LLVM derivations that there's much less room for funny business now than with previous releases. I see that we have a `debugVersion` option we could give LLVM which might reveal a bit more information?
