From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet package fetching experience
Date: Mon, 24 Jun 2024 17:39:20 +0000
Message-ID: <179136.c2187084837@nixpkgs.nixlore.dev>
In-Reply-To: <179136@nixpkgs.nixlore.dev>
References: <179136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179136#issuecomment-2187084837
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YoshiRulz this is probably not the best place to discuss it.

You probably have not noticed it, but I completely removed `fetch-deps` method from the wiki, because in comparison to `nuget-to-nix` it wasted me over 1h trying to get it working and eventually I gave up alltogether while `nuget-to-nix` worked the first time without any shenanigans with nix build system. Unless there is some clear advantage to `fetch-deps` I think it should be completely retired.

Consequentially, I think wiki should say to put `nugetDeps = ./nuget-dep.nix` and tell the reader to use `nuget-to-nix` and never even mention `nugetDeps = null` or `nugetDeps = ""` in the first place.

The same applies to documentation.
