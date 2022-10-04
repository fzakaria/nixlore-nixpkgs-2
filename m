From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Tue, 04 Oct 2022 09:55:13 +0000
Message-ID: <194345.c1266696594@nixpkgs.nixlore.dev>
In-Reply-To: <194345@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#issuecomment-1266696594
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some discussion on the Nix hackers Matrix channel showed that [NixOS/nix#6835](https://github.com/NixOS/nix/issues/6835) is unlikely to be solvable because of how the Sqlite DB works.

What was the reasoning there?  I've used sqlite on readonly-mounted devices before.  You might have to disable locking, which means promising that nothing else has read-write access to the same database.
