From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Sun, 15 May 2022 16:30:14 +0000
Message-ID: <105910.r973193522@nixpkgs.nixlore.dev>
In-Reply-To: <105910@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#pullrequestreview-973193522
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if we use [[ or [ in the file. I think so far we are mixing.

Can you please run shellcheck and fix all reasonable complaints in the code you changed? I think there are some left.

And please remind me to merge that after the 22.05 branch off.

Note to myself:
- test this on my systems.
- send to nixos-dev channel to get more people to review it
