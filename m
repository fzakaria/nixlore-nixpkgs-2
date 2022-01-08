From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: 0.5.4 -> 0.5.7
Date: Sat, 08 Jan 2022 01:12:47 +0000
Message-ID: <152790.c1007853466@nixpkgs.nixlore.dev>
In-Reply-To: <152790@nixpkgs.nixlore.dev>
References: <152790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152790#issuecomment-1007853466
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the git issue, I'm pretty sure thats just because the git library has its own git binary which needs to be patched for nixos. It might be fixed by adding `autoPatchelfHook`.
