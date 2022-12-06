From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support `finalAttrs` style
Date: Tue, 06 Dec 2022 20:43:11 +0000
Message-ID: <194475.r1207292259@nixpkgs.nixlore.dev>
In-Reply-To: <194475@nixpkgs.nixlore.dev>
References: <194475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194475#pullrequestreview-1207292259
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

+2 We should merge this.  I'd like to use it in #204694 and elsewhere.

Ping @roberth (who introduced `mkDerivation (finalAttrs:`) and @Ericson2314 (the `build-support/rust` guru) to see if they have any objections.

This produced no post-eval changes on either OfBorg or my system (which has a lot of overlays) for x86+arm+powerpc full workstation, mips router-only.  So I feel confident it won't break things.  If it does you can blame me.

Reviewed-by: ghost <ghost@users.noreply.github.com>
