From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: 1.21.5 -> 1.23.1
Date: Thu, 10 Mar 2022 22:25:49 +0000
Message-ID: <156578.c1064567581@nixpkgs.nixlore.dev>
In-Reply-To: <156578@nixpkgs.nixlore.dev>
References: <156578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156578#issuecomment-1064567581
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out it's more like https://github.com/xianyi/OpenBLAS/blob/0b678b19dc03f2a999d6e038814c4c50b9640a4e/lapack-netlib/SRC/dlar1v.f#L405 but pretty close the first time.

(backtrace with fortran debug info https://gist.github.com/risicle/c20d85a6922a9cbc92312aa1b0c1f65f)
