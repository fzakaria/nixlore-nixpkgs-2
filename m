From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: fix CVE-2021-23336
Date: Sat, 03 Apr 2021 14:59:57 +0000
Message-ID: <118403.c812876821@nixpkgs.nixlore.dev>
In-Reply-To: <118403@nixpkgs.nixlore.dev>
References: <118403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118403#issuecomment-812876821
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an API change. As is argued in https://bugs.python.org/issue42967, this should not have been merged into CPython (and I agree). By now, "the damage is done". It may cause some breakage with some other downstream packages. Be prepared to patch up failing packages that are still in use.

I won't merge this, but won't block it either.
