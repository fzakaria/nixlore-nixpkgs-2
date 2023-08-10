From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.generators: add toTOML
Date: Thu, 10 Aug 2023 12:49:55 +0000
Message-ID: <243390.c1673156635@nixpkgs.nixlore.dev>
In-Reply-To: <243390@nixpkgs.nixlore.dev>
References: <243390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243390#issuecomment-1673156635
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We were discussing this [on Matrix](https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$A5pgLY6nCLjRx_LD4x3-OUe5RcpPbNKLfSF68X9nmUA?via=nixos.org&via=matrix.org&via=nixos.dev), where @lilyinstarlight made a great point:

To get the property of being able to rebuild a system without internet, [`keep-outputs = true`](https://nixos.org/manual/nix/stable/command-ref/conf-file.html?highlight=NIX_PATH#conf-keep-outputs) should work (mostly, Nix GC has some problems).
