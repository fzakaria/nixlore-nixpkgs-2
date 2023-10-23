From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add ensureRoles option to ensureUsers
Date: Mon, 23 Oct 2023 17:11:04 +0000
Message-ID: <252071.c1775645572@nixpkgs.nixlore.dev>
In-Reply-To: <252071@nixpkgs.nixlore.dev>
References: <252071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252071#issuecomment-1775645572
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I just started attacking this - turns out there is a difference between a user and a role. Users have the `LOGIN` permission applied by default. Do we still want `ensureUsers` renamed to `ensureRoles`?
> 
> Btw, do you have an opinion/preference on this? I never received a response, which is why I stopped working on this PR.

I think I prefer `ensureUsers` and `ensureRoles` separated, DBA PGSQL people knows what it means and how it differs, also it's synced with upstream docs.
