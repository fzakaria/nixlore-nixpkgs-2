From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] btrfs-progs: build from source, not release tarball
Date: Sun, 30 May 2021 16:14:09 +0000
Message-ID: <124974.c851023939@nixpkgs.nixlore.dev>
In-Reply-To: <124974@nixpkgs.nixlore.dev>
References: <124974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124974#issuecomment-851023939
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If upstream is publishing a release tarball, that presumably means they want downstreams to build from the tarball.  I don't think we should deviate from that (in general, not just for this package) unless we have a good reason that applies to the package itself, not overrides people might want to do.

I don't see how using configure scripts that are part of the tarball (and therefore protected against changing by the hash) could cause reproducibility issues.
