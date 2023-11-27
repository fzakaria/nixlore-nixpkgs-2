From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Give a more useful error message when running non-nix ELF binaries on NixOS
Date: Mon, 27 Nov 2023 18:13:22 +0000
Message-ID: <208187.c1828370086@nixpkgs.nixlore.dev>
In-Reply-To: <208187@nixpkgs.nixlore.dev>
References: <208187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208187#issuecomment-1828370086
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should maybe tell the fish people to do better than this, though:
```console
$ ./foo
fish: Job 1, './foo' terminated by signal SIGSEGV (Address boundary error)
```
