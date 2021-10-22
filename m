From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libstdc++.so.6 from GCC requires GLIBC_2.33 but gets linked with glibc-2.32
Date: Fri, 22 Oct 2021 03:32:51 +0000
Message-ID: <138821.c949258302@nixpkgs.nixlore.dev>
In-Reply-To: <138821@nixpkgs.nixlore.dev>
References: <138821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138821#issuecomment-949258302
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure but probably not.

try garbage collecting `nix-collect-garbage --delete-older-than 1m`
