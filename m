From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: 3.1.2 -> 3.2.0
Date: Tue, 02 Mar 2021 08:52:57 +0000
Message-ID: <113932.c788738583@nixpkgs.nixlore.dev>
In-Reply-To: <113932@nixpkgs.nixlore.dev>
References: <113932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113932#issuecomment-788738583
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh No idea. It's been there as long as I've been maintaining it (and longer, according to the commit that introduced it: bf3ca4cb484cdd9d1767f5cd6ef41704e8998009). Maybe it's time to remove it? (In a separate PR, of course.)

~~May be related to this line from the manual: "`nix-env` recursively installs all packages listed in this file when you install a package that has it." (from the [Perl section](https://nixos.org/manual/nixpkgs/stable/#ssec-perl-packaging), admittedly) -- back when `nix-env` was actively encouraged, this would ensure a working `fish`, maybe?~~

tbh, there's so much cruft in this derivation, maybe it's time to (mostly) rewrite it from scratch...
