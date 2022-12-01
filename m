From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: support JIT compilation for version >= 11
Date: Thu, 01 Dec 2022 20:45:03 +0000
Message-ID: <124804.c1334424181@nixpkgs.nixlore.dev>
In-Reply-To: <124804@nixpkgs.nixlore.dev>
References: <124804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124804#issuecomment-1334424181
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed. I think #150801 was the most recent attempt at this, which I think stalled a bit deciding whether we needed a nixos test for this and if we therefore needed a `postgresqlJit` package. I would personally vote yes on both counts, otherwise we'll never discover it breaking.
