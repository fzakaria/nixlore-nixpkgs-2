From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lightdm-slick-greeter: init at 1.5.9
Date: Thu, 18 Aug 2022 08:14:05 +0000
Message-ID: <184409.c1219173029@nixpkgs.nixlore.dev>
In-Reply-To: <184409@nixpkgs.nixlore.dev>
References: <184409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184409#issuecomment-1219173029
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobby285271 thanks for cleaning up the PR! I definitely did miss a few buildInputs for the scripts and other things in the derivation (I only checked if the main package was running successfully), and didn't know if I had to include all the options for it in the module or not; including all of the options instead of just leaving it does seem like a nightmare to maintain, now that I think about it.

Also pretty cool that you switched to slick-greeter as the default; changing default behavior isn't something I wanted to do without approval or something, though, so I held off on that. Nice to see it here though 😄
