From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine (with mingw support)
Date: Thu, 12 Nov 2020 06:06:00 +0000
Message-ID: <103102.c725859834@nixpkgs.nixlore.dev>
In-Reply-To: <103102@nixpkgs.nixlore.dev>
References: <103102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103102#issuecomment-725859834
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wedens Preferably we would enable it by default. Once, binutils 2.34 is [merged to nixpkgs](https://github.com/NixOS/nixpkgs/pull/89793) which contains the [bugfix for stripping wine DLLS](https://github.com/bminor/binutils-gdb/commit/70cf683455e1a3429d517a2e25a36c438474cfde) we can re-enable stripping to avoid the closure increase caused by the header references.
