From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Fri, 14 Jul 2023 01:30:53 +0000
Message-ID: <240498.c1635127821@nixpkgs.nixlore.dev>
In-Reply-To: <240498@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#issuecomment-1635127821
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Failed derivations

Outside of the expected failures due to me not having certain binaries in my Nix Store, the remaining ones are related to missing the custom `postPatchelf` phase.

- [x] Mathematica_13.3.0_BNDL_LINUX.sh.drv (derivation hash: 7wzwnszjqipv89adrssk22ri38msfg4f)
  - https://gist.github.com/ConnorBaker/d6f89ef3100596d7ff5facffe7ac0427
- [x] TensorRT-8.5.1.7.Linux.x86_64-gnu.cuda-11.8.cudnn8.6.tar.gz.drv (derivation hash: s39qfr7dfccm8xssjl1120xjzix01m0p)
  - https://gist.github.com/ConnorBaker/95b15cf21f1ef63f02345ff848d09932
- [x] TensorRT-8.5.2.2.Linux.x86_64-gnu.cuda-11.8.cudnn8.6.tar.gz.drv (derivation hash: dlpp7vgdfk5qwp61wkyi7pmczgyml224)
  - https://gist.github.com/ConnorBaker/b4aff4fc3c943a068fcb06d5efc35a57
- [x] TensorRT-8.5.3.1.Linux.x86_64-gnu.cuda-11.8.cudnn8.6.tar.gz.drv (derivation hash: xycvfh5gj7rq51ij9dyk43wcffddcd2g)
  - https://gist.github.com/ConnorBaker/a085e37953408b60149be8e0dec1b288
- [x] TensorRT-8.6.0.12.Linux.x86_64-gnu.cuda-11.8.tar.gz.drv (derivation hash: rjr5gr05bm11sb00n4zamhy2c2l3h8z5)
  - https://gist.github.com/ConnorBaker/a82b369f62aee09ef2601d8f18f33fe5
- [ ] cuda_documentation-11.8.86.drv (derivation hash: yyyj1j3xiy6zn7vlqc7byw161m1s7h50)
  - https://gist.github.com/ConnorBaker/97bbc9264b5f27b0ddf65ea02c209984
- [ ] nvidia_fs-2.13.5.drv (derivation hash: 83w0w33iglsixz89jcdqyy6jddaim6z6)
  - https://gist.github.com/ConnorBaker/7387bf1dd71437b714df5f5c40dba7c7
- [ ] cuda_demo_suite-11.8.86.drv (derivation hash: 5c3vzbnc85dzf6h1sfg3kb6hg142ahbw)
  - https://gist.github.com/ConnorBaker/48a55697d797d138e0a1aec664ad5684
- [ ] cudatoolkit-10.1.243.drv (derivation hash: 478ghyg23khgp97nqwhnry0lpvidqy9g)
  - https://gist.github.com/ConnorBaker/03428498610ad3c87a0e8d4b18368a3e
