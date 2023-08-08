From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nats-server: 2.9.20 -> 2.9.21
Date: Tue, 08 Aug 2023 00:40:55 +0000
Message-ID: <247506.c1668748311@nixpkgs.nixlore.dev>
In-Reply-To: <247506@nixpkgs.nixlore.dev>
References: <247506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247506#issuecomment-1668748311
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those seem specific to the nix builds, not part of the NATS server.
> 
> If I needed to find out more about what these packages even are, best place is just the repo?

They are dependents of nats-server, and we generally should keep them working on nats-server updates.

Just checked that they are already broken on master, unrelated to this PR.
