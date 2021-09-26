From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plexamp: 3.7.1 -> 1.0.0
Date: Sun, 26 Sep 2021 02:10:02 +0000
Message-ID: <139492.c927214896@nixpkgs.nixlore.dev>
In-Reply-To: <139492@nixpkgs.nixlore.dev>
References: <139492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139492#issuecomment-927214896
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing that there was an accident in plexamp upstream where https://plexamp.plex.tv/plexamp.plex.tv/desktop/latest-linux.yml incorrectly reported the latest version as being 1.0.0 for some period of time and the update script picked up on that and created this PR.

Testing version string ordering is not a straightforward fix since many packages come up with all kinds of creative ways of abusing semver.
