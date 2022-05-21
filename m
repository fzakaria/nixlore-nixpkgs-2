From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra-unstable: 2022-02-07 -> 2022-05-03
Date: Sat, 21 May 2022 12:46:04 +0000
Message-ID: <173218.c1133628467@nixpkgs.nixlore.dev>
In-Reply-To: <173218@nixpkgs.nixlore.dev>
References: <173218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173218#issuecomment-1133628467
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might need to disable that Hydra/Controller/User/ldap-legacy.t test to reduce the amount of failures we'll see on hydra.

Result of `nixpkgs-review pr 173218` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- hydra_unstable
- perl532Packages.TestPostgreSQL
- perl534Packages.TestPostgreSQL

Been running this for a few days now and looks good otherwise.
