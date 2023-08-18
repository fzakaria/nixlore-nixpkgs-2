From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-player: make build options configurable
Date: Fri, 18 Aug 2023 14:42:38 +0000
Message-ID: <218394.c1684023818@nixpkgs.nixlore.dev>
In-Reply-To: <218394@nixpkgs.nixlore.dev>
References: <218394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218394#issuecomment-1684023818
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, but I think the PR should be merged anyway, maybe disabling the option to select backend for now until someone goes through the effort of figuring out all of the build deps of every backend, or just simply leave the option in with the caveat that it may not work.

EDIT: Im currently in the process of adding all the deps.
EDIT: Ok, added, now they just need to be tested.
