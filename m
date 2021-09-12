From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Add dry activation for users/groups
Date: Sun, 12 Sep 2021 09:19:45 +0000
Message-ID: <136605.c917598369@nixpkgs.nixlore.dev>
In-Reply-To: <136605@nixpkgs.nixlore.dev>
References: <136605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136605#issuecomment-917598369
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 It's not relevant since the problem only occurs when adding dependencies to an activation script that does support dry mode to depend on scripts that don't.

Last night I had an idea how to properly fix this and I'll try to implement it now.
