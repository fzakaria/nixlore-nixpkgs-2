From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix on Ubuntu: Rust uses wrong GLIBC.
Date: Sat, 19 Feb 2022 17:30:23 +0000
Message-ID: <156739.c1046067309@nixpkgs.nixlore.dev>
In-Reply-To: <156739@nixpkgs.nixlore.dev>
References: <156739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156739#issuecomment-1046067309
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also: are you using nix's linker ? check that `which cc` and `which ld` point to the store.
