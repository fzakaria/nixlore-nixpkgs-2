From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trashy: Generate and install man page
Date: Mon, 16 Oct 2023 15:32:13 +0000
Message-ID: <260782.c1764750219@nixpkgs.nixlore.dev>
In-Reply-To: <260782@nixpkgs.nixlore.dev>
References: <260782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260782#issuecomment-1764750219
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably not a big deal, but there seems to be a clash with https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/os-specific/darwin/trash/default.nix#L23-L24. Not sure if something should be done about it

On second thought, there might actually not be a clash atm, since this only runs on linux and the other package only runs on darwin.
