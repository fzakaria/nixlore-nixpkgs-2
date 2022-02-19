From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix on Ubuntu: Rust uses wrong GLIBC.
Date: Sat, 19 Feb 2022 17:27:20 +0000
Message-ID: <156739.c1046066531@nixpkgs.nixlore.dev>
In-Reply-To: <156739@nixpkgs.nixlore.dev>
References: <156739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156739#issuecomment-1046066531
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I understand better.
So part of these artifacts where built with a more recent glibc version, it seems. Is the issue fixed when you remove this directory (or run cargo clean, which should have the same effect I think)?
