From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mastodon: Automatic db backup service
Date: Mon, 21 Nov 2022 15:24:54 +0000
Message-ID: <202180.c1322230492@nixpkgs.nixlore.dev>
In-Reply-To: <202180@nixpkgs.nixlore.dev>
References: <202180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202180#issuecomment-1322230492
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can add a Redis database?

I may be mistaken, but my impression is that the content of the Redis database can be repopulated on startup, so it's not necessary to back it up.

> And add backup remote databses

I'm unsure how that works. How about we'll disable automatic backup in that case and you can follow up with a PR that generalises it to the remote case?
