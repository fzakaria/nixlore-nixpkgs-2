From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: Allow bypassing the at-least-one-privileged-user check
Date: Fri, 25 Oct 2024 16:43:41 +0000
Message-ID: <153291.c2438300237@nixpkgs.nixlore.dev>
In-Reply-To: <153291@nixpkgs.nixlore.dev>
References: <153291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153291#issuecomment-2438300237
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the ping! 

This looks like a good idea to me. I think someone had already proposed something along this line (or was actually implemented and reverted?). Anyway, the objection was that sometimes you do want to lock yourself out and an assertion would prevent that use case, but if it can be turned off it's not a problem.

EDIT: Ok, I was confused, this is actually the fix to the assertion that is already in-place.
