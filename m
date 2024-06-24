From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet package fetching experience
Date: Mon, 24 Jun 2024 13:47:47 +0000
Message-ID: <179136.c2186627310@nixpkgs.nixlore.dev>
In-Reply-To: <179136@nixpkgs.nixlore.dev>
References: <179136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179136#issuecomment-2186627310
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've partially reverted your edits to [the wiki](https://wiki.nixos.org/wiki/DotNET) so it reflects the intended `fetch-deps` method. As noted above, it must be `nugetDeps = "";` to init, not `nugetDeps = null;`. I'll submit a PR for the manual if it hasn't been fixed already.

If you push your code somewhere I could review it for you. `buildDotnetModule` is now in a good state, comparable to Python, Rust, etc., and hacks are only needed for unorthodox setups.
