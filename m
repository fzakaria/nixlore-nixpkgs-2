From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: enable `imap` extension by default
Date: Sat, 01 Oct 2022 15:29:47 +0000
Message-ID: <193925.c1264398895@nixpkgs.nixlore.dev>
In-Reply-To: <193925@nixpkgs.nixlore.dev>
References: <193925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193925#issuecomment-1264398895
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then we have the next problem... which is the platform support for `uwimap` which is marked as Linux only... which I don't know if it's actually the case or not: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/uwimap/default.nix#L50

This would have to be investigated.
