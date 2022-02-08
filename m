From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error on changing kernel from vanilla to zen
Date: Tue, 08 Feb 2022 12:31:24 +0000
Message-ID: <158604.c1032558481@nixpkgs.nixlore.dev>
In-Reply-To: <158604@nixpkgs.nixlore.dev>
References: <158604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158604#issuecomment-1032558481
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kernelPackages` is for setting the kernel package **set** that should be used, so you should set it using `boot.kernelPackages = pkgs.linuxPackages_zen;`. Feel free to reopen if this doesn't solve your problem.
