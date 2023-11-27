From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Give a more useful error message when running non-nix ELF binaries on NixOS
Date: Mon, 27 Nov 2023 18:08:42 +0000
Message-ID: <208187.c1828362021@nixpkgs.nixlore.dev>
In-Reply-To: <208187@nixpkgs.nixlore.dev>
References: <208187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208187#issuecomment-1828362021
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first problem is that error message is nearly as impenetrable to most as the old one. NixOS is truly different from the entire rest of the linux space in this regard, and just dumping an error message about an aspect of the environment even most accomplished linux users don't know *exists* isn't really good enough.

The second problem is that bash, or whatever is trying to start the executable, can't actually determine what precisely is missing. All it has to go on is an error code from the kernel afaik. The new behavior of bash is as good as their error reporting can actually be, given the interfaces they're working with.
