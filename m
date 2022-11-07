From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linuxKernel.kernels: updates
Date: Mon, 07 Nov 2022 07:33:51 +0000
Message-ID: <199523.c1305195425@nixpkgs.nixlore.dev>
In-Reply-To: <199523@nixpkgs.nixlore.dev>
References: <199523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199523#issuecomment-1305195425
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, this is probably what broke hardened 4.14 and 4.19:
https://hydra.nixos.org/eval/1784848?filter=.kernel.#tabs-now-fail
(and the same regression happens also on 22.05, naturally)
