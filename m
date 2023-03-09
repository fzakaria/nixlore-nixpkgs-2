From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.67.1 -> 1.68.1
Date: Thu, 09 Mar 2023 19:19:52 +0000
Message-ID: <220373.c1462640771@nixpkgs.nixlore.dev>
In-Reply-To: <220373@nixpkgs.nixlore.dev>
References: <220373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220373#issuecomment-1462640771
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a treewide hash change like this and @danieldk had a [script](https://github.com/NixOS/nixpkgs/pull/122016#issuecomment-841804693), maybe this will help speeding up the process

We can also merge https://github.com/NixOS/nixpkgs/pull/217084 before this and convert all the hashes to `cargoLock`, but this will require people to come to a consensus, which is not the case right now: https://github.com/NixOS/nixpkgs/pull/217084#issuecomment-1456894554
