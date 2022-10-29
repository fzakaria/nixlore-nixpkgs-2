From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.*: disable postgresql tests on darwin
Date: Sat, 29 Oct 2022 15:47:03 +0000
Message-ID: <198305.c1295878149@nixpkgs.nixlore.dev>
In-Reply-To: <198305@nixpkgs.nixlore.dev>
References: <198305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198305#issuecomment-1295878149
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer for the sysctl fix to be made convenient with nix-darwin. (Though I don't know how the hydra builders are managed. If not through nix-darwin, that would seem like a "bug".)

Short of a root cause solution, the added code needs links to an issue to explain to the reader what's going on and whether the workaround is up to date.
