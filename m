From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonImportsCheckPhase: run {pre,post}PythonImportsCheck
Date: Thu, 06 May 2021 11:47:35 +0000
Message-ID: <120300.c833459534@nixpkgs.nixlore.dev>
In-Reply-To: <120300@nixpkgs.nixlore.dev>
References: <120300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120300#issuecomment-833459534
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I guess you could argue that it's okay to load some configuration upon importing.

Anyway, I think there is no real disadvantage to merging this. However, now we should probably wait until breaking changes are allowed again.
