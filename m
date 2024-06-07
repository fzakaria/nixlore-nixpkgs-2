From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcloud crashes with SIGSEGV on recent nixpkgs unstable
Date: Fri, 07 Jun 2024 09:46:17 +0000
Message-ID: <226339.c2154487217@nixpkgs.nixlore.dev>
In-Reply-To: <226339@nixpkgs.nixlore.dev>
References: <226339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226339#issuecomment-2154487217
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the remaining issue is a couple of tests failing on less popular architectures - if you scroll down to the bottom of [the pull request](https://github.com/NixOS/patchelf/pull/544), right after `Some checks were not successful`, you'll see that the tests succeed on x86, but fail for ppc64le, arm64v8 etc - it's possibly related to me misunderstanding some piece of logic:

https://github.com/NixOS/patchelf/pull/544#discussion_r1483322623

I haven't had much time to re-investigate it, but I _do_ have a couple of spare hours this weekend, so I'll try giving it another shot.

That being said, you can still [apply the patch on your system](https://discourse.nixos.org/t/pcloud-gives-segmentation-fault/31330/5?u=patryk27) in the meantime, you don't have to wait until it's merged.
