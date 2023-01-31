From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: fix build on ARMv6
Date: Tue, 31 Jan 2023 12:50:10 +0000
Message-ID: <205176.r1277118306@nixpkgs.nixlore.dev>
In-Reply-To: <205176@nixpkgs.nixlore.dev>
References: <205176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205176#pullrequestreview-1277118306
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is great, thanks!  I notice some of your patches have been accepted upstream.  Would it be possible to `fetchpatch` them from the LLVM repo?  This makes it clearer that they're backports and so would be less scary to people looking at the code and seeing assembly patches.  (But if they don't apply and need to be in the Nixpkgs repo, that's fine.  A note of their upstream commit hash as well as the differential revision would be nice.)

Reviewed-by: alyssais <alyssais@users.noreply.github.com>
