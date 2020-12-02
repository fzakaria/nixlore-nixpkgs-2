From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 8.9 -> 9.2
Date: Wed, 02 Dec 2020 18:42:51 +0000
Message-ID: <105615.c737421119@nixpkgs.nixlore.dev>
In-Reply-To: <105615@nixpkgs.nixlore.dev>
References: <105615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105615#issuecomment-737421119
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ecl/default.nix` does not use boehmgc by default, but `ecl/16.1.2.nix` does. Is that intentional? The intermittent failures in `ecl.pyx` are related to that, and I fixed them by overriding `useBoehmgc` in `sage/default.nix`. I wonder if we should change the default GC, though.
