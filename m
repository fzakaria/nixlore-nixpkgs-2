From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable RANDOM_TRUST_BOOTLOADER on >= 5.4
Date: Wed, 23 Mar 2022 02:32:53 +0000
Message-ID: <165355.c1075852742@nixpkgs.nixlore.dev>
In-Reply-To: <165355@nixpkgs.nixlore.dev>
References: <165355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165355#issuecomment-1075852742
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See:
https://github.com/systemd/systemd/issues/11810
[RDRAND - not all is perfect in the AMD side of things :-/](https://www.youtube.com/watch?v=RoyxwkglSUY)
https://en.wikipedia.org/wiki/Dual_EC_DRBG
https://en.wikipedia.org/wiki/RDRAND#Reception
https://blog.cr.yp.to/20140205-entropy.html
