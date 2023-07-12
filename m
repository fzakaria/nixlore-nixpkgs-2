From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce: init at 1.0.0
Date: Wed, 12 Jul 2023 08:21:01 +0000
Message-ID: <239450.c1632063160@nixpkgs.nixlore.dev>
In-Reply-To: <239450@nixpkgs.nixlore.dev>
References: <239450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239450#issuecomment-1632063160
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are other programs, that require much more setup.

Those do **not** have such a "`longDescription`". In my opinion this should not block the merge.

Also, there is no such thing for eg. `openmw` which also requires original game data.

In my opinion, people who want to use this software usually know in advance that they need the original game data, and if we want to provide helpers for setting everything up, we can provide them in another PR. This details should not block this PR to get the package in.

This extra PR could provide a wrapper and/or a module.
