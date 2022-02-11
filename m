From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package: ilua, nice interactive Lua (as a Jupyter kernel)
Date: Fri, 11 Feb 2022 10:05:24 +0000
Message-ID: <148008.c1036044423@nixpkgs.nixlore.dev>
In-Reply-To: <148008@nixpkgs.nixlore.dev>
References: <148008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148008#issuecomment-1036044423
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @WolfangAukang I can't get it to work, I'm trying:
```console
$ nix run nixpkgs#python39.pkgs.ilua
[ZMQTerminalIPythonApp] WARNING | Kernelspec name lua cannot be found!
[ZMQTerminalIPythonApp] ERROR | No such kernel named lua
jupyter_client.kernelspec.NoSuchKernel: No such kernel named lua
jupyter_client.kernelspec.NoSuchKernel: No such kernel named lua
... with python tracebacks ...
```
I also tried to add `-i lua` to the `ilua` execution without much success.

So I'm hitting the [issue](https://github.com/guysv/ilua/issues/13) you mentioned in https://github.com/NixOS/nixpkgs/issues/148008#issuecomment-982805985 originally.
Did you tried to fix this in any way?
Does that work for you?
