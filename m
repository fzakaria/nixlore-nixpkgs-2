From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt3: remove
Date: Sat, 06 Feb 2021 08:10:55 +0000
Message-ID: <112068.c774422666@nixpkgs.nixlore.dev>
In-Reply-To: <112068@nixpkgs.nixlore.dev>
References: <112068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112068#issuecomment-774422666
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I see now that taskjuggler also needs qt3... Not sure if to remove it as well, there's a newer version of taskjuggler that doesn't need qt3.

I take my words back. The nix files of taskjuggler 2 were not used at all and they only showed up in `git grep` but had no usage from `all-packages.nix`.
