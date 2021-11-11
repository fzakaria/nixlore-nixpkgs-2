From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Thu, 11 Nov 2021 15:54:21 +0000
Message-ID: <131891.c966415229@nixpkgs.nixlore.dev>
In-Reply-To: <131891@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#issuecomment-966415229
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm reluctant to approve this because I agree with you @prusnak. Currently, the situation for DALs in nixpkgs is a bit all over the place. The derivations for emacs and kitty, for example, already have specific steps that are about equivalent to what this PR adds. I think this is a step in the right direction for eliminating that kind of repeated code littered all around nixpkgs, but we're simply replacing it with different copy/paste code which is what we want to avoid in the first place.

OTOH, .desktop application launchers are inherently linux-specific. I can't say for sure that it would be a bulletproof situation to blindly create DALs from desktop files.
