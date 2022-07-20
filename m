From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_restool:_20.12_=E2=86=92_2.4?=
Date: Wed, 20 Jul 2022 17:56:16 +0000
Message-ID: <182203.c1190583644@nixpkgs.nixlore.dev>
In-Reply-To: <182203@nixpkgs.nixlore.dev>
References: <182203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182203#issuecomment-1190583644
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that's been on my TODO list for this package is changing to the "more official" versioning scheme for restool. In this case, it would be v2.3 according to what's in the Makefile for the tag you're fetching. WDYT? I'm also fine with doing that in a followup PR.

This would align us with the versioning convention used by Fedora and SUSE, the other two distros packaging restool at this point. Note also that Fedora is packaging a v2.4 from a random git commit, we could pick up the same version (abd2f5b).

I'm slightly -1 on vendoring a patch here, I think this might be better as an override in your personal nixos config, but could be convinced otherwise. If we go for v2.4 it might be that this isn't needed at all anymore too...
