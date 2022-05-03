From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/check-meta: add a warning for maintainerless derivations
Date: Tue, 03 May 2022 18:16:27 +0000
Message-ID: <170992.r960799179@nixpkgs.nixlore.dev>
In-Reply-To: <170992@nixpkgs.nixlore.dev>
References: <170992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170992#pullrequestreview-960799179
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Not sure about the `valid` changes mixed in here. But the warning for missing maintainers sounds like it could be useful for people interested in that. Personally I'm not looking forward to a wall of warnings, but I guess others may be.

Please at least split the valid change into a different commit, and reconsider making a separate PR for it.

Reviewed-by: Mindavi <Mindavi@users.noreply.github.com>
