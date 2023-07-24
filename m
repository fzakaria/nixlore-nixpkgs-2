From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: edk2 (cross-compilation from x86_64 to aarch64)
Date: Mon, 24 Jul 2023 16:13:28 +0000
Message-ID: <245188.c1648213056@nixpkgs.nixlore.dev>
In-Reply-To: <245188@nixpkgs.nixlore.dev>
References: <245188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245188#issuecomment-1648213056
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I concur, antlr is trying to be executed but it's not a binary for the right platform. This seems to be a breakage upstream as they seem to ship their own ANTLR binaries.
