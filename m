From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mesa: 23.0.3 -> 23.1.1
Date: Sat, 27 May 2023 10:58:50 +0000
Message-ID: <233220.c1565350008@nixpkgs.nixlore.dev>
In-Reply-To: <233220@nixpkgs.nixlore.dev>
References: <233220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233220#issuecomment-1565350008
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was wondering if we should build Mesa with LLVM 16 now that we have it?

IIRC newer LLVM versions are often required for additional features. Would be best if we had some more information on this for the current case of LLVM 16 though (as motivation for bumping the LLVM version).
But in any case: The LLVM version should definitely be bumped via a dedicated commit IMO (makes bisecting easier) - probably even outside of this PR so that we don't have all kinds of sources for regressions at once (it's outside the scope of this PR anyway as LLVM 16 isn't technically required for 23.1).
