From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet package fetching experience
Date: Mon, 24 Jun 2024 18:38:30 +0000
Message-ID: <179136.c2187179555@nixpkgs.nixlore.dev>
In-Reply-To: <179136@nixpkgs.nixlore.dev>
References: <179136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179136#issuecomment-2187179555
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YoshiRulz seriously, the `fetch-deps` script as you put in wiki is not going to work for standalone packages that are not part of `nixpkgs`, not to mention the need to sometimes `import <nixpkgs>`. E.g. it is not universal, so it is going to confuse people. Given that `nuget-to-nix` only needs a csproj to work, it should be the preferred way.

Why do you insist on bringing the `fetch-deps` back? As far as I can see it does not have any advantages over `nuget-to-nix` whatsoever and has multihour pitfalls in setting it up.
