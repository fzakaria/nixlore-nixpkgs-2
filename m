From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-21.11] types.singleLineStr: strings that don't contain '\n'
Date: Wed, 26 Jan 2022 18:08:53 +0000
Message-ID: <156073.c1022458461@nixpkgs.nixlore.dev>
In-Reply-To: <156073@nixpkgs.nixlore.dev>
References: <156073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156073#issuecomment-1022458461
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you. that really does rely on surprising behaviour, ie multi-line keys being treated as multiple keys. not sure whether to revert, but would tend to say no. if you're not the only bit by this new check we'll definitely reconsider, but for now it feels like the check avoids more problems than it causes. we'll definitely keep an eye on this.
