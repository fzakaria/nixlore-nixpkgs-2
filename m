From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Wed, 03 Apr 2024 14:48:05 +0000
Message-ID: <227914.c2034832054@nixpkgs.nixlore.dev>
In-Reply-To: <227914@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#issuecomment-2034832054
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RISC-V is not relevant here.

* There is no port of https://github.com/oriansj/stage0 for it
* I see no benefits in it given the abundance of x86 and ARM processors
* RISC-V support is still super new and experimental in Nixpkgs
* RISC-V in general is still super new and experimental
* It'd massively complicate the bootstrap because old GCC versions don't support the platform and we need those as intermediate steps
