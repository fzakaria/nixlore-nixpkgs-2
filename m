From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustup isn't patching binaries in `$sysroot/libexec`.
Date: Thu, 11 Aug 2022 07:28:12 +0000
Message-ID: <186052.c1211640482@nixpkgs.nixlore.dev>
In-Reply-To: <186052@nixpkgs.nixlore.dev>
References: <186052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186052#issuecomment-1211640482
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed it for now just by extending the conditional.
It would be also possible to create a custom gcroot to the rustup installation directory, even without calling `nix-build`: https://github.com/nix-community/nix-direnv/blob/b353b222c1624bc82fddbe7dc287a105354322c8/direnvrc#L123
but I leave this for another day as this requires more time than I want to spent now on this problem.
