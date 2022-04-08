From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xgboost: checkPhase demands GPUs when built with cudaSupport
Date: Fri, 08 Apr 2022 22:56:54 +0000
Message-ID: <167931.c1093445873@nixpkgs.nixlore.dev>
In-Reply-To: <167931@nixpkgs.nixlore.dev>
References: <167931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167931#issuecomment-1093445873
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I set up https://github.com/samuela/cuda-nix-testsuite/ to help with this, but if we can get them incorporated into nixosTests that's great too!

My goal with cuda-nix-testsuite is to eventually find someone with a compatible GPU and set up a GH Actions to run them on hardware... but maybe we could do that with official nixos tests as well? I'm not sure.
