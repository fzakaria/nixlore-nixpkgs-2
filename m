From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.stringLike: init
Date: Thu, 21 Sep 2023 01:33:14 +0000
Message-ID: <256353.r1636738614@nixpkgs.nixlore.dev>
In-Reply-To: <256353@nixpkgs.nixlore.dev>
References: <256353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256353#pullrequestreview-1636738614
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder, could `types.str` (and all types on top of it) use `check = isStringLike` and coerce using `toString`?

Also, are there more than just the linked use-case?
