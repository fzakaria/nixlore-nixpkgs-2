From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonImportsCheckPhase: run {pre,post}PythonImportsCheck
Date: Fri, 23 Apr 2021 07:28:29 +0000
Message-ID: <120300.c825454508@nixpkgs.nixlore.dev>
In-Reply-To: <120300@nixpkgs.nixlore.dev>
References: <120300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120300#issuecomment-825454508
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, fair.

Then I'd be more in favor of adding `{pre,post}PythonImportsCheck` -- running things twice seems like a recipe for disaster (or at least, a recipe for potentially-bad-things happening).
