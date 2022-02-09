From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Abiword crashes when something is copied
Date: Wed, 09 Feb 2022 02:42:38 +0000
Message-ID: <158665.c1033286219@nixpkgs.nixlore.dev>
In-Reply-To: <158665@nixpkgs.nixlore.dev>
References: <158665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158665#issuecomment-1033286219
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting. Could you please post the backtrace with debug symbols?

You can do that by adding `dontStrip = true;` to the package expression (see wiki article on [Debug symbols](https://nixos.wiki/wiki/Debug_Symbols) for more info), installing that, running it and then posting here the output of `bt` inside `coredumpctl gdb`.
