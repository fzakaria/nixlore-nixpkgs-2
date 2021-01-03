From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: rkvm: Virtual KVM switch for Linux machines
Date: Sun, 03 Jan 2021 07:01:26 +0000
Message-ID: <108276.c753577515@nixpkgs.nixlore.dev>
In-Reply-To: <108276@nixpkgs.nixlore.dev>
References: <108276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108276#issuecomment-753577515
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I misunderstood. I think they bundle their input.h for building their lib, but expect `linuxHeaders` to be providing `linux/input.h`, so I'm adding that to the clang_args too...
