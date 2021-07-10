From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Sat, 10 Jul 2021 18:44:50 +0000
Message-ID: <127736.c877685119@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#issuecomment-877685119
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to cause a weird regression in some cases: https://github.com/NixOS/nixpkgs/pull/129506#issuecomment-877664572

I suspect it's cases where stdenv is used in some more complex way, e.g. the 64+32-bit for wine.  Anyway, if we can't pinpoint it rather soon, I'd suggest to revert for now until we can solve it, so other changes don't get blocked by this.
