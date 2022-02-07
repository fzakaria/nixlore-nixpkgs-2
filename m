From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Merge pull request #155048 from mweinelt/python2-must-die"
Date: Mon, 07 Feb 2022 00:46:33 +0000
Message-ID: <157959.c1030960745@nixpkgs.nixlore.dev>
In-Reply-To: <157959@nixpkgs.nixlore.dev>
References: <157959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157959#issuecomment-1030960745
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to have a deprecation mechanism which is compatible with ofborg and hydra.

Perhaps we could have something that is "the opposite" of how aliases work today, in which users have to explicitly opt out of. And for nixpkgs machinery we can just do something like `config.disregardDeprecations = true;` to avoid emitting stuff to stderr for ofborg and hydra.

Then again, the average user will probably do something like, "Why am I getting a python is deprecation error, when I'm not using it?"
