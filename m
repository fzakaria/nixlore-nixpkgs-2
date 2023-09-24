From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 4.34.115 -> 4.34.120
Date: Sun, 24 Sep 2023 21:27:35 +0000
Message-ID: <257135.c1732673301@nixpkgs.nixlore.dev>
In-Reply-To: <257135@nixpkgs.nixlore.dev>
References: <257135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257135#issuecomment-1732673301
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, since this isn't mentioned otherwise in this PR: usually r-ryantm and the updaterScript would take care of those bumps, but it seems like this particular `update.sh` bails out if Linux and Darwin versions are not in sync (not sure why?). This is why no auto-update PR from r-ryantm got created for this version bump.
