From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: batctl for riscv64
Date: Sat, 17 Jun 2023 22:40:35 +0000
Message-ID: <237690.c1595877524@nixpkgs.nixlore.dev>
In-Reply-To: <237690@nixpkgs.nixlore.dev>
References: <237690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237690#issuecomment-1595877524
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out I couldn't reproduce it because my machine has riscv emulation enabled, the makefile is calling a riscv version of pkg-config. I'm testing a fix to the problem at the moment
