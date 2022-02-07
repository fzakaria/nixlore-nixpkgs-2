From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipewire Update Broke EasyEffects
Date: Mon, 07 Feb 2022 15:51:23 +0000
Message-ID: <158476.c1031620624@nixpkgs.nixlore.dev>
In-Reply-To: <158476@nixpkgs.nixlore.dev>
References: <158476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158476#issuecomment-1031620624
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting. Could you please post the backtrace with debug symbols?

You can do that by adding `dontStrip = true;` to `easyeffects` package expression (see wiki article on [Debug symbols](https://nixos.wiki/wiki/Debug_Symbols) for more info), installing that, running it and then posting here the output of `bt` inside `coredumpctl gdb`.
