From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build cycle detected when using niv on darwin-aarch64(M1) with unstable
Date: Sat, 25 Feb 2023 19:49:33 +0000
Message-ID: <217549.c1445191094@nixpkgs.nixlore.dev>
In-Reply-To: <217549@nixpkgs.nixlore.dev>
References: <217549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217549#issuecomment-1445191094
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okie, seems to be a duplicate of:
https://github.com/NixOS/nixpkgs/issues/140774

There's already a fix pending:
https://github.com/NixOS/nixpkgs/pull/216857 (which I've just confirmed to revive Niv as well)

The problem can be also worked around:
https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-1371565125
