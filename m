From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multimc: add Microsoft account support
Date: Thu, 09 Sep 2021 16:00:15 +0000
Message-ID: <137147.c916230094@nixpkgs.nixlore.dev>
In-Reply-To: <137147@nixpkgs.nixlore.dev>
References: <137147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137147#issuecomment-916230094
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that the Client ID should not be hardcoded. Ideally, MultiMC's derivation would need an argument allowing one to specify their own client ID and have it compiled into the package. If there were to be an "official" client ID for this package, I'd like to reach out to the NixOS foundation and see if they are interested in managing this sort of thing instead of having a client id owned by an individual. Besides, I also think that this whole client id obfuscation charade is ridiculous at best, we could trivially obtain the official MultiMC client ID and use it in this package and there's nothing stopping us technically. The OAuth client ID is certainly not "confidential" as the author claims  it is in their repo (as opposed to an OAuth Client Secret for "confidential" OAuth clients for example), this is simply an intimidatory tactic
