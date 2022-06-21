From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] woodpecker-{agent,cli,server}: init at 0.15.3
Date: Tue, 21 Jun 2022 13:38:24 +0000
Message-ID: <178441.c1161762248@nixpkgs.nixlore.dev>
In-Reply-To: <178441@nixpkgs.nixlore.dev>
References: <178441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178441#issuecomment-1161762248
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you plan to add a module?

I plan on migrating my own configuration from Drone to Woodpecker, if nothing breaks in that process.

I don't think I'll be adding a module (in this MR at least), mostly because one might want to have multiple instances of the agent running at once on the same machine (which is not supported very well by the module system), e.g: a `docker` backend and an `exec` backend.
