From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add ensureUsers option
Date: Tue, 15 Aug 2023 11:14:17 +0000
Message-ID: <248334.c1678767052@nixpkgs.nixlore.dev>
In-Reply-To: <248334@nixpkgs.nixlore.dev>
References: <248334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248334#issuecomment-1678767052
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Good point, I agree on this. But this argument somehow also applies to the current implementation of `nextcloud.config.adminuser` and `nextcloud.config.adminpasswordFile`.

As pointed out in the PR description, it would be nice to move all `config` options into the freeForm type `extraOptions` which could be renamed to `settings`.

So if I manage to migrate the `adminuser` into `ensureUsers` we'll still stick to a non-declerative approach as before but then with a more generic interface?

Being able to add additional users is helpful with bootstrapping test and dev environments using the NixOS Nextcloud module :)

But nevertheless I understand your concern :)
