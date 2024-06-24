From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet package fetching experience
Date: Mon, 24 Jun 2024 19:44:45 +0000
Message-ID: <179136.c2187283805@nixpkgs.nixlore.dev>
In-Reply-To: <179136@nixpkgs.nixlore.dev>
References: <179136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179136#issuecomment-2187283805
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of that was before it was fixed and properly documented—I think 23.11 was the first release in which the .NET builder and helpers worked well, so it's still quite young. (And no I haven't really contributed anything, but I have put many hours into [packaging a Mono project](https://github.com/TASEmulators/BizHawk/blob/ce1df52af24604f23f720e6da5951f2873484ba5/Dist/packages.nix#L81).)

My intent with changing the wiki was to be *consistent*, so that everyone uses the same convention for NuGet deps and hopefully we can avoid confusion going forward. I left the `nuget-to-nix` method there as a fallback. One could just as easily copy a `deps.nix` from an existing project and then run the `fetch-deps` script, overwriting it.
