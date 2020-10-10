From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimc: remove unneeded flag
Date: Sat, 10 Oct 2020 20:56:04 +0000
Message-ID: <96192.r506125875@nixpkgs.nixlore.dev>
In-Reply-To: <96192@nixpkgs.nixlore.dev>
References: <96192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96192#pullrequestreview-506125875
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've been going through my home directory seeing what I could make follow the XDG basedir spec, and I was just about to submit this exact same pull request. I can confirm that `multimc` now does the right thing and uses `~/.local/share/multimc` on my machine.

The one downside is that the update will confuse every user who doesn't know they need to move the directory or tell multimc where to look. Is there some way we can ease the transition?

Reviewed-by: solson <solson@users.noreply.github.com>
