From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] raft-canonical: 0.16.0 -> 0.17.1
Date: Sun, 29 Jan 2023 19:46:28 +0000
Message-ID: <213406.c1407753391@nixpkgs.nixlore.dev>
In-Reply-To: <213406@nixpkgs.nixlore.dev>
References: <213406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213406#issuecomment-1407753391
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lxd 5.10/5.0.2 were released before raft-canonical 0.17.1, so there is not yet an lxd release using this. This came out while I was working on upgrading raft 0.16.0 but I opted to skip it for that reason (and it was enough work troubleshooting the tests on 0.16.0).

We may want to wait for lxd 5.11 because of this ~~as it looks like this is failing to build lxd 5.10 anyway~~.
