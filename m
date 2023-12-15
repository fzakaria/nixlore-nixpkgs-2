From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mealie
Date: Fri, 15 Dec 2023 10:00:55 +0000
Message-ID: <254260.c1857595826@nixpkgs.nixlore.dev>
In-Reply-To: <254260@nixpkgs.nixlore.dev>
References: <254260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254260#issuecomment-1857595826
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up trying tandoor for a while, but was not satisfied with its UX. Mealie development on the other hand appears to not be dead, and is currently in the process of releasing a v1.0.0!

I managed to get their RC2 docker container running on my NixOS VPS without too much trouble. See my config here if you want to replicate it: https://github.com/anoadragon453/dotfiles/commit/3bf4f6f0cd2c14b26a9dc1a9420ce2102a6e6036#diff-e3ae1acc3c94ad463336aada02b70015c228252eb6edbde48872483e8efc1ac9. The most annoying bit was getting it to connect to my system's PostgreSQL instance, though mealie does support SQLite.

Note that there were a few bugs in mealie and nixpkgs 23.11 that needed to be worked around here. Each are commented in the linked file.
