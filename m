From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "use sqlalchemy 1.3.x for mautrix-telegram"
Date: Mon, 21 Jun 2021 18:49:43 +0000
Message-ID: <127707.c865264426@nixpkgs.nixlore.dev>
In-Reply-To: <127707@nixpkgs.nixlore.dev>
References: <127707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127707#issuecomment-865264426
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should not be merged as-is, otherwise we'd break mautrix-telegram again. Also we have several versioned packages already and can catch potential conflicts using `pythonCatchConflictsHook`, so one would find problems during the derivation's build.

I don't have a strong opinion about whether to instantiate a new python package-set or do overrides manually.

Also (slightly) related: #127599.
