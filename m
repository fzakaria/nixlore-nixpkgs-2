From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "use sqlalchemy 1.3.x for mautrix-telegram"
Date: Tue, 22 Jun 2021 22:34:28 +0000
Message-ID: <127707.c866381537@nixpkgs.nixlore.dev>
In-Reply-To: <127707@nixpkgs.nixlore.dev>
References: <127707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127707#issuecomment-866381537
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's why we have the `pythonCatchConflictsHook`, correct?

Imagine hitting such a conflict when building `home-assistant`, with thousands of Python dependencies. That's impossible to trace back and solve and hence should be avoided by doing the override on a per-application basis.
