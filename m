From: "tomjnixon" <tomjnixon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: 5.9.6.2225 -> 5.10.0.2450
Date: Mon, 16 May 2022 17:58:47 +0000
Message-ID: <166085.c1127970370@nixpkgs.nixlore.dev>
In-Reply-To: <166085@nixpkgs.nixlore.dev>
References: <166085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166085#issuecomment-1127970370
X-GitHub-Login: tomjnixon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tomjnixon Can you push your fix to a branch, so that I can merge your commit into this PR? I guess we should split out the version update into a separate PR.

Sure, they are here:
https://github.com/NixOS/nixpkgs/compare/LutzCle:zoom...tomjnixon:zoom

I also rebased onto master here, and gave it a quick test:

https://github.com/NixOS/nixpkgs/compare/master...tomjnixon:zoom_rebase

This is required because the package has changed a bit since this PR started. If you like you could reset to that, or I could make a new PR. I don't see the need to have separate PRs for two arbitrary version bumps.
