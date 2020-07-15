From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-modules.opt-einsum: Fix broken build since upgrading numpy
Date: Wed, 15 Jul 2020 15:30:32 +0000
Message-ID: <93107.r449074276@nixpkgs.nixlore.dev>
In-Reply-To: <93107@nixpkgs.nixlore.dev>
References: <93107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93107#pullrequestreview-449074276
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

##### Reviewed points

- [x] package build on x86_64
- [x] all depending packages build: *there are broken dependents, but not due to this PR.*

##### Comments

Adding a patch is somewhat brittle and should definitely be fixed upstream asap. However, it only affects the test suite. And it is still better than the package not building at all.

Reviewed-by: milibopp <milibopp@users.noreply.github.com>
