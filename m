From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protoc-gen-twirp_typescript: updated to latest (last) version
Date: Tue, 25 Jul 2023 11:12:43 +0000
Message-ID: <198269.r1545216305@nixpkgs.nixlore.dev>
In-Reply-To: <198269@nixpkgs.nixlore.dev>
References: <198269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198269#pullrequestreview-1545216305
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice to hear that :D 

You are almost done, https://github.com/NixOS/nixpkgs/pull/198269/commits/9218d1700a7b2fbe1b50e711495b2a3bd8d0806f also includes the actual package update please make it only include the changes to `maintainers/maintainer-list.nix`

The easiest way to fix this is probably to do a `git reset --mixed 9fadaa2576d10be07f48c9a5eaa02579f2339354` and then `git add maintainers/maintainer-list.nix` and git commit -m "maintainers: add dgollings" and then add the other changes and also do a new commit for them.
