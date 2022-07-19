From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.22.3 -> 0.23.0
Date: Tue, 19 Jul 2022 00:08:50 +0000
Message-ID: <181168.c1188455805@nixpkgs.nixlore.dev>
In-Reply-To: <181168@nixpkgs.nixlore.dev>
References: <181168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181168#issuecomment-1188455805
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey, I figured out the cause, but I can't get through to the root cause.
Somehow having a feature with a question mark in it, breaks the build in nix (it ends up not passing in any features at all).
I really don't know why.
I'm going to leave it at version 0.22.3 for now and I will disable kafka completely (by default) on the next version upgrade.
(unless someone figures out the problem, unfortunately I don't really have time).
