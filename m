From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: deterministic .desktop file
Date: Wed, 10 Jun 2020 20:04:28 +0000
Message-ID: <89179.c642228309@nixpkgs.nixlore.dev>
In-Reply-To: <89179@nixpkgs.nixlore.dev>
References: <89179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89179#issuecomment-642228309
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm going to close this PR since now it is possible to set the sway package in home-manager to null.
The only reason against closing, it's that I prefer to be more deterministic, instead of picking the first sway version in `PATH`
I'm going to think a bit more about it, but if I cannot find a better reason for this PR, I'll close it
