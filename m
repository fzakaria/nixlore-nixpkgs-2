From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencl-headers: 2020.06.16 -> 2021.06.30
Date: Sun, 07 Nov 2021 23:41:39 +0000
Message-ID: <134228.c962703944@nixpkgs.nixlore.dev>
In-Reply-To: <134228@nixpkgs.nixlore.dev>
References: <134228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134228#issuecomment-962703944
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this update should be backward compatible, and only implements new additions to the opencl spec. Would be nice to have this for 21.11 so that we can build packages requiring opencl 3.

Built on x86_64-linux on the merge commit: `wine hashcat pyrit virtualgl clinfo waifu2x-converter-cpp ethminer cgminer wf-recorder python3.pkgs.{sasmodels,pyopencl} sycl-info cl ocl-icd opencl-clang opencl-clhpp clblas clmagma katago leela-zero`
No regressions, and I think that takes care of most of the direct dependers.
