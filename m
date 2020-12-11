From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnutar: reproducible by default?
Date: Fri, 11 Dec 2020 11:48:39 +0000
Message-ID: <106643.c743148858@nixpkgs.nixlore.dev>
In-Reply-To: <106643@nixpkgs.nixlore.dev>
References: <106643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106643#issuecomment-743148858
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed there, it will impact users of `nix-shell`. Working around that by excluding the hook in a `nix-shell` leads to increasing inconsistencies between the actual build environment and that produced by `nix-shell`. Difficult.
