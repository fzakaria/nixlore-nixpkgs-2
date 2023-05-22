From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spark: 3.2.2 -> 3.4.0
Date: Mon, 22 May 2023 10:33:04 +0000
Message-ID: <230737.c1556974986@nixpkgs.nixlore.dev>
In-Reply-To: <230737@nixpkgs.nixlore.dev>
References: <230737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230737#issuecomment-1556974986
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand how a change this significant got merged a couple of days after the PR was opened, with just a "LGTM".

Simple answer. The "security" tag. Take a look at the number of security PRs we have to get through. Package maintainers do not generally respond anywhere near quickly or reliably enough for an effective security response.

> Ofborg only seems to request reviews from maintainers that are members of the Nix org on github.

If you're on the maintainers list you should have been added to the NixOS/nixpkgs-maintainers team. Not sure why you haven't been.

Do indeed re-add the old releases, as long as they're marked with their `knownVulnerabilities` I'll approve them.
