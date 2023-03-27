From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuaPackage: throw instead of marking as broken package
Date: Mon, 27 Mar 2023 06:52:18 +0000
Message-ID: <219846.c1484596677@nixpkgs.nixlore.dev>
In-Reply-To: <219846@nixpkgs.nixlore.dev>
References: <219846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219846#issuecomment-1484596677
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really doubt that they'll rework their build system just because we ask.  Maybe if we did the work, but I'm certainly not up for it.  Some hints on reasons are in https://github.com/wahern/cqueues/issues/3

I can't see why `luajitPackages.cqueues` was **not** marked as broken before this PR.
