From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Mon, 27 Nov 2023 09:59:42 +0000
Message-ID: <105910.c1827513228@nixpkgs.nixlore.dev>
In-Reply-To: <105910@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#issuecomment-1827513228
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the current manpage mentions switch --generation n which is not yet available so the situation is quite confusing!

Oh damn... -.- That one is totally on me. I extracted the `list-generations` feature into a separate MR and even though I was certain that I fixed the man-page in that MR at some point not to include that reference I must have messed it up...
I don't have a clue on how to push this MR, so in order to avoid confusion I'll remove that sentence in a different MR...
