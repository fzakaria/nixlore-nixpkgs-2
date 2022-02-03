From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] go, buildGoModule, buildGoPackage: default to 1.17
Date: Thu, 03 Feb 2022 23:59:40 +0000
Message-ID: <154059.c1029512851@nixpkgs.nixlore.dev>
In-Reply-To: <154059@nixpkgs.nixlore.dev>
References: <154059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154059#issuecomment-1029512851
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll be checking for invalid vendor hashes from "old" PRs every day or so for a couple of weeks and then probably weekly for a couple of months so anything that does break shouldn't be broken for very long.

Waiting a week or so before I do a treewide PR to drop all of the `buildGo117` overrides that are now unnecessary.
