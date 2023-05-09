From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/alertmanager: add checkConfig option
Date: Tue, 09 May 2023 00:20:22 +0000
Message-ID: <207093.c1539223761@nixpkgs.nixlore.dev>
In-Reply-To: <207093@nixpkgs.nixlore.dev>
References: <207093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207093#issuecomment-1539223761
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the `environmentFile` option could be greatly improved by using [LoadCredential](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#LoadCredential=ID:PATH) as well because of this modules use of `DynamicUser`.

Not sure if you're interested in tackling that too @ymarkus.

:smile:

Regardless... thanks for the PR :clinking_glasses:
