From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeroad: Split data from binaries again
Date: Fri, 16 Apr 2021 21:39:35 +0000
Message-ID: <119643.c821577628@nixpkgs.nixlore.dev>
In-Reply-To: <119643@nixpkgs.nixlore.dev>
References: <119643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119643#issuecomment-821577628
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Great. It's nice if hydra can build it for us. Also good to see that you're willing to maintain the package.

I'm playing it weekly with a group of friends, it's the least I could do. :smile:

> Haven't tried this yet, might try later. Overall the idea is good and I like it.

Note that this is not a new idea (although I only realized this after I fixed it). This also how it was made sure that it was built on hydra before 0.0.24. (See https://github.com/NixOS/nixpkgs/blob/7f21b53fc075755d34a16ec7a352389578a3de50/pkgs/games/0ad/rootdir_env.patch and https://github.com/NixOS/nixpkgs/blob/7f21b53fc075755d34a16ec7a352389578a3de50/pkgs/games/0ad/game.nix.)
