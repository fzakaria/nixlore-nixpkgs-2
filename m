From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmscon: unstable-2018-09-07 -> 9.0.0
Date: Thu, 23 Jun 2022 19:57:40 +0000
Message-ID: <178749.c1164812303@nixpkgs.nixlore.dev>
In-Reply-To: <178749@nixpkgs.nixlore.dev>
References: <178749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178749#issuecomment-1164812303
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on top of the meson changes and edited the PR message accordingly. 

I didn't see anything in the Nixpkgs manual about the case of depending on another PR being merged, so my (current) assumption is that when the meson change is merged, the commits this PR has will be seen as already included and thus won't have duplicates, but I could very much be wrong. 

Please let me know if I should just rebase out the commits this depends on.

Also since this update by itself shouldn't cause a mass rebuild, it still targets master.
