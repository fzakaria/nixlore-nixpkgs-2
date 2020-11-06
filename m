From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [20.09] Staging next
Date: Fri, 06 Nov 2020 20:39:07 +0000
Message-ID: <102662.c723289438@nixpkgs.nixlore.dev>
In-Reply-To: <102662@nixpkgs.nixlore.dev>
References: <102662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102662#issuecomment-723289438
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Short term (til the next release), I think I'm going to go with just handling this with a project.

converting to a master-like workflow (staging + staging-next) would mean creating a `staging-next-20.09` branch and a related hydra job set, and removing the current staging-20.09 jobset. Most of which I don't have permissions to do even if I wanted.

I'll bring this up in the release retro https://discourse.nixos.org/t/20-09-release-retrospective/9851, and we can discuss a way forward. Long term, I will probably advocate for reflecting the master process of having staging + staging-next branches for the release so that we can more easily "batch" changes, and not have to do as much "project management" with moving items around.
