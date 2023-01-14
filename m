From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextflow: 22.04.5 -> 22.10.4
Date: Sat, 14 Jan 2023 02:06:45 +0000
Message-ID: <195835.c1382634051@nixpkgs.nixlore.dev>
In-Reply-To: <195835@nixpkgs.nixlore.dev>
References: <195835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195835#issuecomment-1382634051
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I added the github user names of those who wanted to be maintainers, but don't we need to also add our information to the `maintainer-list.nix` file? 

Yes, that's why the metadata check fails.

> Should that be part of this commit?

Separate commit please.

> Also I had to change the java dependency from jre to openjdk17 because jre is now version 19 which nextflow doesn't like. Is there a better way to do this?

That's how you do it.
