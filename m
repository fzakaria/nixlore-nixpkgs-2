From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix GHC loadArchive clang++ error on macOS
Date: Thu, 09 Dec 2021 23:42:01 +0000
Message-ID: <149942.c990406884@nixpkgs.nixlore.dev>
In-Reply-To: <149942@nixpkgs.nixlore.dev>
References: <149942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149942#issuecomment-990406884
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I haven't tested this patch on GHC 8.8.4, 9.0.1, or 9.2.1.

I've only applied it to those expressions following IOHK's guidance (as they apply this patch in their repository to all versions of GHC following 8.6.4).

---

EDIT: If possible I would really appreciate it if we could back port this to earlier versions of `nixpkgs` (`21.11` at a minimum, but `21.05` would also be wonderful).

I was bitten by it on `x86_64-darwin` before (but I wasn't sufficiently motivated to track down a solution at the time); today I ran into it again on `aarch64-darwin` now that I'm trying to use nixpkgs with one of the new M1 MacBook Pros.
