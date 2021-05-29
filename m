From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: support JIT compilation for version >= 11
Date: Sat, 29 May 2021 08:53:23 +0000
Message-ID: <124804.c850798550@nixpkgs.nixlore.dev>
In-Reply-To: <124804@nixpkgs.nixlore.dev>
References: <124804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124804#issuecomment-850798550
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed the postgresql test to verify that JIT is working (through the plan analyzer) and that it does still return the right results (by running a query with JIT being on).
