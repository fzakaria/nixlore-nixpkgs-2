From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] boost: default to boost 1.77 and refactor
Date: Mon, 11 Oct 2021 18:03:24 +0000
Message-ID: <138309.c940257482@nixpkgs.nixlore.dev>
In-Reply-To: <138309@nixpkgs.nixlore.dev>
References: <138309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138309#issuecomment-940257482
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replacing the darwin-specific patch with an equivelent substituteInPlace allows it to work across versions (including 1.77). Still probably a ton of broken packages that wont build without passing boost = boost16x but the PR is ready for review.
