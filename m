From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_12: 12.0.0 -> 12.0.1
Date: Sun, 18 Jul 2021 09:05:34 +0000
Message-ID: <124484.c882025301@nixpkgs.nixlore.dev>
In-Reply-To: <124484@nixpkgs.nixlore.dev>
References: <124484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124484#issuecomment-882025301
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please give feed back if you this back port has a change to land in 21.05.

What do you mean? Is the question if we should backport this (/ if I think a backport would have a chance to land)? In that case I'd say that this makes sense to backport if it fixes things and given that `llvmPackages_latest` on NixOS 21.05 still points to LLVM 11 it shouldn't even cause that many rebuilds.
