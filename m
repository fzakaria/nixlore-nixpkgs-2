From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: torchvision does not build with `cudaSupport = true` override
Date: Sat, 11 Mar 2023 23:12:16 +0000
Message-ID: <220586.c1465046879@nixpkgs.nixlore.dev>
In-Reply-To: <220586@nixpkgs.nixlore.dev>
References: <220586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220586#issuecomment-1465046879
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe assert torch.cudaSupport is more explicit? Idk

I'm not super comfortable with asserts in the derivation because (afaik) they can't be overridden. Thoughts on me updating `meta.broken` to ensure either both are compiled with CUDA, or neither are?
