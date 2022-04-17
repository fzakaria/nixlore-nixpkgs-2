From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evolution crashes when closing the message compose window
Date: Sun, 17 Apr 2022 03:18:52 +0000
Message-ID: <168939.c1100794642@nixpkgs.nixlore.dev>
In-Reply-To: <168939@nixpkgs.nixlore.dev>
References: <168939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168939#issuecomment-1100794642
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to reproduce on 5181d5945ed. Do you see any errors in systemd journal? Could you provide backtrace (entering `bt` into `coredumpctl gdb`). Ideally with [debug symbols](https://nixos.wiki/wiki/Debug_Symbols#NixOS) installed.
