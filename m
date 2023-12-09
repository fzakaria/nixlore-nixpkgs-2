From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Sat, 09 Dec 2023 16:39:46 +0000
Message-ID: <218020.r1773750577@nixpkgs.nixlore.dev>
In-Reply-To: <218020@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#pullrequestreview-1773750577
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm still a little hesitant to accept the /avatars change given the issue @emilylange has shared, i.e. https://github.com/go-gitea/gitea/issues/20918. I wouldn't be surprised if that changes soonish and we'll need to drop it again.

Also, given that we're not exactly doing what upstream recommends, I'd still like to see a VM test, that confirms that assets and avatars are loaded properly.
