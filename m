From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage fails to build git dependencies
Date: Thu, 29 Jun 2023 01:19:32 +0000
Message-ID: <240243.c1612299836@nixpkgs.nixlore.dev>
In-Reply-To: <240243@nixpkgs.nixlore.dev>
References: <240243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240243#issuecomment-1612299836
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this isn't (yet) something we can do anything about

I have some questionably bad ideas to deal with specific cases of dependencies that lack integrity hashes and/or resolved URLs in lockfiles that could be generalized to this kind of problem for transitive dev deps too, but I doubt it would work well and it'll be a bit before I have the stuff together to make even that work (I'm having to rewrite lockfile fixup)

Really if every dependency is not locked, there's not much we can do about it that isn't a major hack in the end
