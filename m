From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_18: 1.18.4 -> 1.18.5
Date: Tue, 02 Aug 2022 06:42:02 +0000
Message-ID: <184617.c1202081226@nixpkgs.nixlore.dev>
In-Reply-To: <184617@nixpkgs.nixlore.dev>
References: <184617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184617#issuecomment-1202081226
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 really, please test your builds locally, against the branch it's targeting. This should have shown up quite early, as the patch removed in https://github.com/NixOS/nixpkgs/pull/184644 failed to apply in this version of the PR.

Also, it wouldn't have hurt to leave this PR up for review for more than 3 hours, to actually give more people time to look at it.

The nix code also had a comment stating this should be dropped with the next bump containing the patch.
