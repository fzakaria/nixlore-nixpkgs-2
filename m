From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] iroh: init at 0.1.0
Date: Sun, 30 Oct 2022 18:17:30 +0000
Message-ID: <198678.r1161173069@nixpkgs.nixlore.dev>
In-Reply-To: <198678@nixpkgs.nixlore.dev>
References: <198678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198678#pullrequestreview-1161173069
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a very similar expression packaging this locally, but then opened https://github.com/n0-computer/iroh/pull/239 to get the lockfile added upstream - it should really not be us providing the lockfile downstream... I'll add a comment to the upstream PR. With iroh now tagging a release, maybe it's a good idea to also add lockfiles.
