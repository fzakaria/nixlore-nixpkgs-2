From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make gprbuild build on Darwin
Date: Fri, 10 Feb 2023 01:12:11 +0000
Message-ID: <211526.c1425042151@nixpkgs.nixlore.dev>
In-Reply-To: <211526@nixpkgs.nixlore.dev>
References: <211526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211526#issuecomment-1425042151
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternatively, we could add a new package (e.g. fixGPRBuildDarwinDylibNames) that just does replaces @rpath/<dylib_basename> references, and depend on that. That avoids the mass rebuild, but means a second package that wouldn't really be warranted were it not for the mass rebuild consideration.

What you can do is define `fixGPRBuildDarwinDylibNames` so you can have a quicker feedback loop and afterward you can rename it and PR staging (it is dedicated for mass re build) and then we can come back with this PR. You can ping at NixOS/darwin-maintainers for this.
