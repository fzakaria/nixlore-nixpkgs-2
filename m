From: "kfl" <kfl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosml: dontPatchElf = true
Date: Sun, 20 Jun 2021 15:00:23 +0000
Message-ID: <127565.c864567478@nixpkgs.nixlore.dev>
In-Reply-To: <127565@nixpkgs.nixlore.dev>
References: <127565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127565#issuecomment-864567478
X-GitHub-Login: kfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A small clarification to the "Without this fix, MosML cannot dynamically load its own libraries
(most notably the "Unix" module)." part.

Moscow ML uses `RPATH`/`RUNPATH` to find the dynamically loaded C extensions. For the Basic Library modules this is the `IntInf`, `Socket` and `Unix` modules.
