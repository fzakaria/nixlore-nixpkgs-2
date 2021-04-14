From: "The-Compiler" <The-Compiler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qutebrowser: 2.1.1 -> 2.2.0
Date: Wed, 14 Apr 2021 15:24:25 +0000
Message-ID: <119376.c819605398@nixpkgs.nixlore.dev>
In-Reply-To: <119376@nixpkgs.nixlore.dev>
References: <119376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119376#issuecomment-819605398
X-GitHub-Login: The-Compiler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does Nix on macOS use `.so` ELF files, or does it use Mach-O? I'd assume the latter? Then that approach won't work anyways...

Not sure what to do here. Would you suggest Nix just patching the guessing based on the PyQtWebEngine version then? I'm considering doing that upstream as well, but it will break once QtWebEngine 5.15.4 is out.

On a second thought, at least QtWebEngine 5.15.4 won't come with a new Chromium version, so most likely the version difference doesn't actually matter much in practice.
