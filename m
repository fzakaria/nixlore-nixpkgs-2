From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins.fzf-fish: 5.6 -> 7.3
Date: Thu, 09 Sep 2021 13:31:03 +0000
Message-ID: <137153.c916096526@nixpkgs.nixlore.dev>
In-Reply-To: <137153@nixpkgs.nixlore.dev>
References: <137153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137153#issuecomment-916096526
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada 
Thank you for a check and a comment!
I found a solution that avoids this failure.
https://discourse.nixos.org/t/dev-tty-not-available-in-checkphase-when-writing-my-first-derivation/10492

This change makes the checkPhase  successful, maybe...
