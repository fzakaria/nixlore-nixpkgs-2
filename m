From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: buck2
Date: Thu, 13 Jul 2023 04:55:26 +0000
Message-ID: <226677.c1633544686@nixpkgs.nixlore.dev>
In-Reply-To: <226677@nixpkgs.nixlore.dev>
References: <226677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226677#issuecomment-1633544686
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of #243148, there are now buck2 binaries, thanks to the Meta team doing releases! They can be updated every two weeks easily. So that means you don't need a Flake, cache, or any expensive build steps.

Please let me know if the binary doesn't work for you; I've done some light testing on NixOS, and it seems to work fine in a normal `nix shell` environment; if things are broken somehow, we can pull it or figure something out.
