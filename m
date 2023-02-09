From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update watchman (and create all the packages it now depends on)
Date: Thu, 09 Feb 2023 05:57:18 +0000
Message-ID: <181787.c1423675863@nixpkgs.nixlore.dev>
In-Reply-To: <181787@nixpkgs.nixlore.dev>
References: <181787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181787#issuecomment-1423675863
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- rebased to resolve conflicts
- updated everything to `v2023.01.30.00` (to match folly, which was recently upgraded and was the source of the conflicts as well as build errors)
- cleaned up some more cruft (`configureFlags` aren't used anymore since the project moved to CMake)
- made `stateDir` overridable, for any folks not okay with the default
- updated license to mit (watchman [was relicensed](https://github.com/facebook/watchman/commit/bca70f0bfaa2da0de4603ddecf042763f794ee79))
