From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix run ...` error: unfree license, but no option to allow unfree
Date: Sun, 24 Jan 2021 10:42:08 +0000
Message-ID: <109421.c766326235@nixpkgs.nixlore.dev>
In-Reply-To: <109421@nixpkgs.nixlore.dev>
References: <109421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109421#issuecomment-766326235
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rubenmoor some of us re-export an unfree nixpkgs from our own flakes.

I can run it, for example, with `nix shell github:colemickens/nixcfg/c99653cda#pkgs.x86_64-linux.hplipWithPlugin -c sudo hp-setup` (note, `nix shell` since `nix run` doesn't take `--command` anymore.)
