From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: only apply raspberry pi patches to raspberry pi builds
Date: Tue, 25 Jan 2022 11:00:57 +0000
Message-ID: <146634.c1021063369@nixpkgs.nixlore.dev>
In-Reply-To: <146634@nixpkgs.nixlore.dev>
References: <146634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146634#issuecomment-1021063369
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> at some point in the future we may need to apply "for Nixpkgs" patches, and at that point the issue comes back.

I'm perfectly fine with "for nixpkgs" patches breaking my out-of-nixpkgs build though. Less so with "for raspberry pi" patches breaking my non-raspberry-pi build. I think that even if `buildUBoot` isn't intended as an external interface, it should still be maximally useful for building other u-boots --- regardless of whether it's used outside nixpkgs or within nixpkgs in the future.
