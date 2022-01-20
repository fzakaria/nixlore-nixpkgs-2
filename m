From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: expose forAllSystems
Date: Thu, 20 Jan 2022 14:44:48 +0000
Message-ID: <155709.c1017581638@nixpkgs.nixlore.dev>
In-Reply-To: <155709@nixpkgs.nixlore.dev>
References: <155709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155709#issuecomment-1017581638
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the thoughts. Good point on only adding packages to X system if it's actually packaged for that system. I might work on a function that only adds a package to X system if it's a match in meta.platforms that can go in flake-utils or something.

Also yes I'm very curious as to how to make flakes more "cross-compile friendly" going forward

I'll close this
