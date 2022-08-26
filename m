From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages: Fix formatting of the entire file
Date: Fri, 26 Aug 2022 13:45:42 +0000
Message-ID: <188382.c1228510283@nixpkgs.nixlore.dev>
In-Reply-To: <188382@nixpkgs.nixlore.dev>
References: <188382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188382#issuecomment-1228510283
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, I just fetched staging and staging-next and the file is different. We should probably wait with this until the file is in sync on these branches so they can be merged cleanly (some time close to a new staging cycle).

About the backport thing: Yeah, it will probably be painful. But if we do this close to (22.11) release, the timeframe where it's painful is minimal. I will keep this in mind until then.
