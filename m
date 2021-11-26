From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: use qemu_kvm
Date: Fri, 26 Nov 2021 12:00:55 +0000
Message-ID: <144106.c979927278@nixpkgs.nixlore.dev>
In-Reply-To: <144106@nixpkgs.nixlore.dev>
References: <144106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144106#issuecomment-979927278
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you're right. I was looking at [what changed](https://hydra.nixos.org/api/scmdiff?rev2=b165ce0c4efbb74246714b5c66b6bcdce8cde175&type=git&uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git&branch=&rev1=e544ee88fa4590df75e221e645a03fe157a99e5b) between [the last successful build](https://hydra.nixos.org/build/157173743) and [the following one](https://hydra.nixos.org/build/157233259) and this is the only thing that stood out. But I missed the fact that this test is just **very** flaky: it mostly fails, but it randomly worked on 2021-10-31, on 2021-08-31, on 2021-07-18, on 2021-06-05, and so on. So looking at the particular regression range I did is useless.
