From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Mon, 21 Nov 2022 20:58:42 +0000
Message-ID: <195606.c1322632336@nixpkgs.nixlore.dev>
In-Reply-To: <195606@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#issuecomment-1322632336
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since 28-Oct 1.5.1 packages are available in that location. If I understand the changes in the PR correctly the comment is outdated but 1.6.x package should be available in aarch64-linux, am I right?

Should be re-enabled as of https://github.com/NixOS/nixpkgs/pull/195606/commits/392df0cf61d6d2ea4a370d266a32dad0eb61adda

As for the version chains, I'm way too unfamiliar with Nix to have an opinion on that but from my limited understanding, there's not much we can do to avoid chains if a Crystal package depends on a certain version e.g. Invidious using Kemal < 1.3.0
