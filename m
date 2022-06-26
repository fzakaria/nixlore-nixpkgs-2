From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb: 4.0, 4.2, 4.4 and 5.0 broken at master
Date: Sun, 26 Jun 2022 22:56:16 +0000
Message-ID: <171928.c1166669762@nixpkgs.nixlore.dev>
In-Reply-To: <171928@nixpkgs.nixlore.dev>
References: <171928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171928#issuecomment-1166669762
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I used the work fix but it won't fix completely so I reworded but you get 2 GitHub link.

I managed to build mongod v5 (in nix-shell) with `install-mongod` as target as I have not 600Go (doc say 13 for minimal and 600 with test and al.) for nixos. (might be used for create a minimal variant)

I took a commit of master that doesn't need to drop gcc version.

> For unkown reason I can't build with nixos-rebuild. So I relaunched with -K and wait for another 8h \:) (I hope it isn't a disk-space issue 😬). So not easy to debug+I am a new user.

The reason was it copy and donc move it.

Do you think hydra can add exception to MongoDB once all free versions are dropped ?
