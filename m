From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: torchvision does not build with `cudaSupport = true` override
Date: Wed, 15 Mar 2023 18:14:53 +0000
Message-ID: <220586.c1470527479@nixpkgs.nixlore.dev>
In-Reply-To: <220586@nixpkgs.nixlore.dev>
References: <220586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220586#issuecomment-1470527479
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ohhh i see, yeah that's tricky. i could envision someone creating a nix-shell with both `torchWithCuda` and `torchvision` and then being very surprised to learn that `torchvision` is not built with CUDA support
