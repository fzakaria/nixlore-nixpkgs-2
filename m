From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: undefined symbol __clock_nanosleep in librt.so
Date: Sun, 16 Aug 2020 19:45:48 +0000
Message-ID: <95425.c674569275@nixpkgs.nixlore.dev>
In-Reply-To: <95425@nixpkgs.nixlore.dev>
References: <95425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95425#issuecomment-674569275
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved

So I was using stack, with nix integration enabled, using a shell.nix file. This shell.nix file was using haskell.nix, which was pinned with another version of nixpkgs than my `<nixpkgs>`.
This made a mismatch of glibc version, which most likely provoked the issue.
