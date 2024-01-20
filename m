From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Sat, 20 Jan 2024 21:38:17 +0000
Message-ID: <190129.c1902270974@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1902270974
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AkechiShiro thanks for testing!  On `nuget-to-nix`, unfortunately that's just how it works even before this change.  It's not very user friendly, as it's mostly been just used internally in fetch-deps.

I actually have a change kicking around somewhere where I ported it to python (mostly so it could do concurrent http).  That's one of the things I plan on getting up for review after this.
