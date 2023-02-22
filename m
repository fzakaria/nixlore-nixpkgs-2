From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-coredump: fix group id
Date: Wed, 22 Feb 2023 14:10:39 +0000
Message-ID: <215345.c1440078232@nixpkgs.nixlore.dev>
In-Reply-To: <215345@nixpkgs.nixlore.dev>
References: <215345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215345#issuecomment-1440078232
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Likely not, unless the user decides to do some manual migration. Or shall we guard this behind a stateVersion?

Agreed.

> Actually I think we should deprecate the practice of assigning static gid/uid to these systemd users altogether. As these ids are already inconsistent across distributions, and I think no one would rely on them to be of some specific value (across machines or something).

I disagree. It's good for when you e.g. use impermanence -- it's just one more user to not have to keep track of.

cc @NixOS/systemd for their thoughts ^^
