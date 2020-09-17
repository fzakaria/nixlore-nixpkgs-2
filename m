From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmidecode version bump to 3.2.8
Date: Thu, 17 Sep 2020 20:32:10 +0000
Message-ID: <98171.c694483858@nixpkgs.nixlore.dev>
In-Reply-To: <98171@nixpkgs.nixlore.dev>
References: <98171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98171#issuecomment-694483858
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I have seen here, there is no need for version bumping. Version bumping is just a convention, and in Nixpkgs those things have way less importance compared with other distros. They aren't used by anything serious as an internal algorithm for self-updating. (Even because the ryantm bot does this for us :P )

By updating the expression with the required patches, the build bots will update the package automatically (after a couple of days I suppose).

Further, [the most recent version on Repology is 3.2 anyway](https://repology.org/project/dmidecode/versions). There is no motivation to edit version string here.

On the other hand, I suggest creating a new expression, something like "dmidecode/unstable.nix" fetching the last Git sources. But it can wait...
