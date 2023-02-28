From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: fix test suite
Date: Tue, 28 Feb 2023 15:20:42 +0000
Message-ID: <218719.c1448372244@nixpkgs.nixlore.dev>
In-Reply-To: <218719@nixpkgs.nixlore.dev>
References: <218719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218719#issuecomment-1448372244
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, although even so it would still not explain why the linker-related change affected the behavior.  It wasn't just because of triggering a new build, because I also verified that triggering a rebuild of `proj` before my linker change still succeeded.
