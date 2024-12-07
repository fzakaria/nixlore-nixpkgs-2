From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: native riscv64-linux: error: cannot bootstrap GHC on this platform ('riscv64-linux' with libc 'defaultLibc')
Date: Sat, 07 Dec 2024 16:52:21 +0000
Message-ID: <231537.c2525243592@nixpkgs.nixlore.dev>
In-Reply-To: <231537@nixpkgs.nixlore.dev>
References: <231537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231537#issuecomment-2525243592
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You just need to make sure your `tryEval` actually forces what fails: e.g. `builtins.tryEval pkgs.shellcheck-minimal.outPath`.

Thank you! I've opened https://github.com/NixOS/nixpkgs/pull/362868
