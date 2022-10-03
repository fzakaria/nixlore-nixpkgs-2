From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: drop R_ARM_COPY.patch
Date: Mon, 03 Oct 2022 17:03:31 +0000
Message-ID: <194253.r1128735131@nixpkgs.nixlore.dev>
In-Reply-To: <194253@nixpkgs.nixlore.dev>
References: <194253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194253#pullrequestreview-1128735131
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I agree we should drop the patch. Dropping `R_ARM_COPY` relocs against glibc's globals is a clear breakage of even simple programs. I think GHC's check is not quite correct and tests for something too generic. +1 to revert.

Reviewed-by: trofi <trofi@users.noreply.github.com>
