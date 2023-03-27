From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuaPackage: throw instead of marking as broken package
Date: Mon, 27 Mar 2023 07:48:09 +0000
Message-ID: <219846.c1484664079@nixpkgs.nixlore.dev>
In-Reply-To: <219846@nixpkgs.nixlore.dev>
References: <219846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219846#issuecomment-1484664079
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't see why `luajitPackages.cqueues` was **not** marked as broken before this PR.

The `.disabled` part for `cqueues` is overridden in `overrides.nix` but somehow that doesn't work now.

But overall the overriding in this case already was so complicated that I can't see why start from the generated expression.
