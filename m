From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Wed, 06 Dec 2023 11:58:02 +0000
Message-ID: <256324.c1842729570@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#issuecomment-1842729570
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] Ofborg shows missing attributes; I guess we should drop a warning in the "breaking changes" discourse too
- [ ] Why use camel case for file names? I suppose it's to match file names and attribute names, but I don't see anyone else do that
- [ ] I ran out of compute for the moment 🙈 but I also wanted just prior to the merge to skim through `nix-diff` between e.g. `cuda_nvcc`, `cuda_cudart`, `saxpy`, maybe `nccl` and `magma` on master and in this PR rebased on master. The motivation is that the changes mostly concern Nix evaluation and we mostly expect to get similar drvs, but if we e.g. lost something during the moves we'd see different phases or maybe even different inputs
