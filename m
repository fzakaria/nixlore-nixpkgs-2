From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet package fetching experience
Date: Mon, 24 Jun 2024 21:05:45 +0000
Message-ID: <179136.c2187401330@nixpkgs.nixlore.dev>
In-Reply-To: <179136@nixpkgs.nixlore.dev>
References: <179136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179136#issuecomment-2187401330
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YoshiRulz I think the change to `use e.g. nix-prefetch-git` is also bad, because it introduces yet another dependency, and does not link an instruction to get it. What was wrong with trying to build and getting the hash from the log?
