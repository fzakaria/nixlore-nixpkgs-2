From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add ensureRoles option to ensureUsers
Date: Mon, 23 Oct 2023 17:08:51 +0000
Message-ID: <252071.c1775641997@nixpkgs.nixlore.dev>
In-Reply-To: <252071@nixpkgs.nixlore.dev>
References: <252071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252071#issuecomment-1775641997
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A testcase would also be nice.

Indeed, I planned to add one once I'd finished the rest.

> I just started attacking this - turns out there is a difference between a user and a role. Users have the `LOGIN` permission applied by default. Do we still want `ensureUsers` renamed to `ensureRoles`?

Btw, do you have an opinion/preference on this? I never received a response, which is why I stopped working on this PR.
