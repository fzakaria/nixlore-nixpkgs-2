From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace base64 encoded hashes
Date: Wed, 03 Jun 2020 17:27:29 +0000
Message-ID: <89423.c638341772@nixpkgs.nixlore.dev>
In-Reply-To: <89423@nixpkgs.nixlore.dev>
References: <89423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89423#issuecomment-638341772
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way this was generated is rather inefficient so I don't think it's really usable for that, but the plan is to enforce this in the evaluation checks. Otherwise we can't really maintain this.
