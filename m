From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytorch / pytorch-bin behave diffrently wrt cuda
Date: Thu, 27 Oct 2022 00:51:46 +0000
Message-ID: <189372.c1292824268@nixpkgs.nixlore.dev>
In-Reply-To: <189372@nixpkgs.nixlore.dev>
References: <189372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189372#issuecomment-1292824268
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future googlers, check out the `python3Packages.torchWithCuda` package which should do what you want. As @tpwrules suggests, the best UX is to use it via the cuda-maintainers cache maintained by @NixOS/cuda-maintainers.

I'm going to close this for now, since I think this is basically working as intended (or at least as closely as possible) as @tpwrules notes.
