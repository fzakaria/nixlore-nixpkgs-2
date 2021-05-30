From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] btrfs-progs: build from source, not release tarball
Date: Sun, 30 May 2021 16:38:13 +0000
Message-ID: <124974.c851027257@nixpkgs.nixlore.dev>
In-Reply-To: <124974@nixpkgs.nixlore.dev>
References: <124974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124974#issuecomment-851027257
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That'd be a departure from existing practice -- we've always preferred using release tarballs, and not having autoconf/automake dependencies unless necessary for patching.  There are probably hundreds of packages in Nixpkgs that work this way.

I don't think this is a change that should be made piecemeal, one package at a time, with different people making different arguments and coming to different conclusions every time.
