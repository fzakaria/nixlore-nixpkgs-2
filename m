From: "Michael-J-Ward" <Michael-J-Ward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change `types.string` error to a warning instead
Date: Thu, 10 Aug 2023 17:31:48 +0000
Message-ID: <248278.c1673627655@nixpkgs.nixlore.dev>
In-Reply-To: <248278@nixpkgs.nixlore.dev>
References: <248278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248278#issuecomment-1673627655
X-GitHub-Login: Michael-J-Ward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nope, it's really just the warning that's printed, no locations. But we can't do any better afaik unless we make https://github.com/NixOS/nixpkgs/pull/99132 work again (which I think could be doable if types explicitly specify their recursion), but I don't have the time for that now

Is there a recommendation for manually debugging this? 

`--show-trace` does not appear to include a single line from my flake.
