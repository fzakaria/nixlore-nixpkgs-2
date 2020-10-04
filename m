From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: add auto label merge conflicts
Date: Sun, 04 Oct 2020 00:35:40 +0000
Message-ID: <99064.c703181815@nixpkgs.nixlore.dev>
In-Reply-To: <99064@nixpkgs.nixlore.dev>
References: <99064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99064#issuecomment-703181815
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How many API calls per PR and how many PRs an hour?

Also this seems to cause the stale label to be removed when it adds the conflict label? Kind of makes the stale bot less useful for PRs.

Edit: I guess it would also be a race between the conflict and stale labels as the conflict label will reset the stale countdown.
