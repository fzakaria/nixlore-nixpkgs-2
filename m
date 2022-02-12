From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad: 1.2.3 -> 1.2.6
Date: Sat, 12 Feb 2022 23:14:23 +0000
Message-ID: <157932.c1037563311@nixpkgs.nixlore.dev>
In-Reply-To: <157932@nixpkgs.nixlore.dev>
References: <157932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157932#issuecomment-1037563311
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> New version of nomad out (1.2.5), probably will need backporting

1.2.x isn't in release-21.11, so I wonder why we need to backport this, given that both 1.0 and 1.1 are still supported (via https://endoflife.date/nomad).

> Just changed to 1.12.6 which fixes several CVEs: [hashicorp/nomad@v1.2.6 (release)](https://github.com/hashicorp/nomad/releases/tag/v1.2.6)

A security problem is another matter, I hope they fixed that on their other version tracks as well.
