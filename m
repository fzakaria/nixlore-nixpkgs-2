From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.meta.getLicenseFromSpdxIdOr: init
Date: Tue, 09 Apr 2024 18:29:04 +0000
Message-ID: <149990.r1989815177@nixpkgs.nixlore.dev>
In-Reply-To: <149990@nixpkgs.nixlore.dev>
References: <149990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149990#pullrequestreview-1989815177
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I have to agree that functions shouldn't throw a warning if you can't know whether the warning would be thrown without calling it.

If I could roll back time, I would've wanted `getLicenseFromSpdxId` to throw an error in case there's no match. Implicit defaults are not a great thing. I'd be interested in deprecating this function in the future, instead preferring `getLicenseFromSpdxIdOr`.
