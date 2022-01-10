From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Rename `meson_0_60` to `meson` and update some packages
Date: Mon, 10 Jan 2022 16:44:52 +0000
Message-ID: <154172.c1009099197@nixpkgs.nixlore.dev>
In-Reply-To: <154172@nixpkgs.nixlore.dev>
References: <154172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154172#issuecomment-1009099197
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Removing them would require rewriting the history.

That shouldn't be hard, and I think it would make it much clearer for people looking back to see what happened if we squashed all the reverts and both of the upgrades together.  (It would also be nice to move the package fixes ahead of the meson changes in the PR to avoid having commits where those packages are broken, which would make things easier for people trying to bisect those packages in future.)  I'm happy to volunteer to do that rebase if you want.

> Where? I only see a green checkmark.

[I see the following:](https://logs.nix.ci/?key=nixos/nixpkgs.154172&attempt_id=22f7af76-2f54-47f4-b00f-2ec5cd9c7cdd) (but I'm not sure it's related to Meson)

> Test "paths" failed with error: "command `test -f /testpath-modified` unexpectedly succeeded"
