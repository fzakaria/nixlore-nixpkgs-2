From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Sat, 30 Jan 2021 21:34:54 +0000
Message-ID: <105026.c770284269@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-770284269
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python2 error is indeed gone with the latest autoconf version. I've rebased the tree onto master and added the required changes here:

https://github.com/andir/nixpkgs/commits/apple-silicon

Feel free to pull this in. I'll open a PR against nixpkgs master to include the latest autoconf version so we aren't introducing it here.
