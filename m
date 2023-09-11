From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add ensureRoles option to ensureUsers
Date: Mon, 11 Sep 2023 02:38:57 +0000
Message-ID: <252071.c1713072443@nixpkgs.nixlore.dev>
In-Reply-To: <252071@nixpkgs.nixlore.dev>
References: <252071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252071#issuecomment-1713072443
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just started attacking this - turns out there is a difference between a user and a role. Users have the `LOGIN` permission applied by default. Do we still want `ensureUsers` renamed to `ensureRoles`?
