From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gambit: refactor
Date: Tue, 09 Mar 2021 22:56:37 +0000
Message-ID: <113405.c794570667@nixpkgs.nixlore.dev>
In-Reply-To: <113405@nixpkgs.nixlore.dev>
References: <113405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113405#issuecomment-794570667
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And yes, I will fix the regression in my ongoing PR, but there is no easy solution to cross-compiled bootstrap. Executing binaries of both architectures (possibly via qemu) will be required.
