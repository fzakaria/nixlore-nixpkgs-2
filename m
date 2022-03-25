From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.16.4 -> 1.16.5
Date: Fri, 25 Mar 2022 01:04:22 +0000
Message-ID: <165545.c1078554232@nixpkgs.nixlore.dev>
In-Reply-To: <165545@nixpkgs.nixlore.dev>
References: <165545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165545#issuecomment-1078554232
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I've tried backporting the patches, but sadly they can't be cleanly backported, and if it were just the minor issues I'd say 🤷, but since it a few of the more serious ones I'd suggest backporting the whole 1.16.x release of gitea to 21.11. I know that's probably not preferable as there are db migrations, and users aren't able to downgrade back to 1.15.x once bumped to 1.16, but I think that might be the best route forward. I'll defer to your knowledge/expertise in nixos packaging though. If you'd like to have a more synchronous conversation on this I can be found in the Gitea matrix.
