From: "MazeChaZer" <MazeChaZer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/spiped: remove broken chmod's from preStart
Date: Wed, 03 Jul 2024 12:04:35 +0000
Message-ID: <209368.c2205918365@nixpkgs.nixlore.dev>
In-Reply-To: <209368@nixpkgs.nixlore.dev>
References: <209368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209368#issuecomment-2205918365
X-GitHub-Login: MazeChaZer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs a rebase/merge, as 6987ff3a4f70ea2c2a3de816eba82a06c9a6fddc also changed the line that creates the `/var/lib/spiped` directory.

Otherwise, this PR looks great, the code that is removed here gave me the same problems and I also think it should go.
