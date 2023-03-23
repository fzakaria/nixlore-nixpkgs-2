From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: fix impurities for Zig compiler and Zig outputs
Date: Thu, 23 Mar 2023 07:14:16 +0000
Message-ID: <214440.c1480703429@nixpkgs.nixlore.dev>
In-Reply-To: <214440@nixpkgs.nixlore.dev>
References: <214440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214440#issuecomment-1480703429
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should be setting the baseline for all Nixpkg packages but we should do it through a different approach.
The current approach also affects packages built by the end users, when it should ideally only affect packages built by the system itself.

The following are relevant:
https://github.com/NixOS/nixpkgs/pull/214440#issuecomment-1421655194
https://github.com/ziglang/zig/issues/14281

Edit: I think the approach that Ekaitz is taking for Guix is a good role model.
https://issues.guix.gnu.org/60889 (especially the section on cross compilation)
