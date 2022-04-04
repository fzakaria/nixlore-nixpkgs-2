From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 07:05:03 +0000
Message-ID: <167016.c1087189568@nixpkgs.nixlore.dev>
In-Reply-To: <167016@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#issuecomment-1087189568
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> True, not by hydra.nixos.org but any other hydra. I suppose it's possible to also import such file into a flake and expose the tests under checks, but I am not sure about that.

@SomeoneSerge is the CUDA CI expert right now. we should figure out how to get these redist packages into the cuda-maintainers cache
