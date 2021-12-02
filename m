From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mxu11x0: 1.4 -> 4.1
Date: Thu, 02 Dec 2021 19:56:06 +0000
Message-ID: <148045.c984954287@nixpkgs.nixlore.dev>
In-Reply-To: <148045@nixpkgs.nixlore.dev>
References: <148045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148045#issuecomment-984954287
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uralbash could you try applying this patch if you have a local checkout and do 
`nix-build -KA linuxKernel.packages.linux_x_y.mxu11x0` (replace x_y with your version)? The modules should be in your `./result/lib/path/to/mod/mxu...ko`. If you are not on a nixos supported kernel, you can build your own or override the versions as mentioned in this [wiki](https://nixos.wiki/wiki/Linux_kernel).
Unfortunately, I don't have a hardware to test.
