From: "dunxen" <dunxen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: rename passwordFile in hashedPasswordFile
Date: Wed, 13 Sep 2023 08:59:26 +0000
Message-ID: <254080.c1717228411@nixpkgs.nixlore.dev>
In-Reply-To: <254080@nixpkgs.nixlore.dev>
References: <254080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254080#issuecomment-1717228411
X-GitHub-Login: dunxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This somehow breaks my setup.

~~FWIW, I've been looking around at what might have broken my similar setup and I can't understand why it would be this PR (it's just a rename) but it's the only one touching users/passwords I can find since a few days ago. Seems it has to do with `users.mutableUsers = false` though as everything is fine with that removed (true). Probably deserves a separate issue to not continue discussion on a closed PR, but can't find what may have caused it.~~

EDIT: @rnhmjoj spotted the issue above
