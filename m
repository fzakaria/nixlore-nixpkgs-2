From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sane: cleanup & new option
Date: Sun, 21 Nov 2021 19:01:19 +0000
Message-ID: <137028.c974874137@nixpkgs.nixlore.dev>
In-Reply-To: <137028@nixpkgs.nixlore.dev>
References: <137028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137028#issuecomment-974874137
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I generalized that into:
> > > * Overlays are not an option to avoid affecting other packages.
> 
> I don’t see what it has to do with overlays though.

Making this module use an overlay for `sane-backends` would make it rebuild `sane-backends` if the `scanSnap` option values were to be changed.
