From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gourmand: init at 1.0.0, +dependency
Date: Wed, 13 Sep 2023 21:03:59 +0000
Message-ID: <151923.c1718315099@nixpkgs.nixlore.dev>
In-Reply-To: <151923@nixpkgs.nixlore.dev>
References: <151923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151923#issuecomment-1718315099
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What timing, I have just begun using NixOS and was wondering what it would take to get gourmand packaged... Would it make more sense to reopen this or start a new PR? Suggestions about where to look to overcome the place you got stuck?

I haven't looked at the details closely, but it's likely upstream would have to be patched to support SQLAlchemy >2.0. This might be achievable while retaining upstream's current SQLAlchemy 1.4 compatibility, so I'd check if that's possible, send whatever patches to upstream, and then, for the Nixpkgs package, probably target the latest Gourmand RC release, with the patches applied. The RCs have a different set of dependencies, but it looks like a lot of them are packaged now.
