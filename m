From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: remove isMachO helper function
Date: Thu, 16 Sep 2021 22:53:54 +0000
Message-ID: <138186.c921316509@nixpkgs.nixlore.dev>
In-Reply-To: <138186@nixpkgs.nixlore.dev>
References: <138186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138186#issuecomment-921316509
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault

> We may want to consider merging straight to master instead of staging

I'm not really sure where the best place is to merge this tbh, I'll defer that to more knowledgable people.

> We should add a test that a trivial `nix develop` works so that this doesn't happen again

Yeah, that's a good idea. Is there any way we can actually set the `nixpkgs` input in a flake (since we'd make a trivial flake in the test) to the current Nixpkgs tree being tested, though? I can't think of a trivial way to do this...
