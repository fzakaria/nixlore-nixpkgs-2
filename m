From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix #91570 cassandra driver
Date: Thu, 02 Jul 2020 13:43:00 +0000
Message-ID: <91662.c653013514@nixpkgs.nixlore.dev>
In-Reply-To: <91662@nixpkgs.nixlore.dev>
References: <91662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91662#issuecomment-653013514
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reproduce, what I do is:

1. Check out this branch
2. `nix-shell -A python37Packages.cassandra-driver`
3. `unpackPhase`
4. `cd cassandra-driver*`
5. `setuptoolsBuildPhase`
6. `setuptoolsCheckPhase`
