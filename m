From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [docs] Define backport criteria
Date: Mon, 28 Feb 2022 08:03:02 +0000
Message-ID: <125701.c1053988131@nixpkgs.nixlore.dev>
In-Reply-To: <125701@nixpkgs.nixlore.dev>
References: <125701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125701#issuecomment-1053988131
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The intention there was to review the upstream's changelog, if there's no stated breaking changes we should take upstream at their word.

Obviously the world isn't perfect, but desired affect was to allow for things like zfs 2.1 to be backported.

There's somewhat of an implicit, "at the discretion of the package managers" to all of these criteria.
