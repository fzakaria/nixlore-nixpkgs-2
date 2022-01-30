From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: 5.4.2 -> 5.5.2
Date: Sun, 30 Jan 2022 02:27:26 +0000
Message-ID: <156291.c1025053439@nixpkgs.nixlore.dev>
In-Reply-To: <156291@nixpkgs.nixlore.dev>
References: <156291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156291#issuecomment-1025053439
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dduan Nice! That new approach with the centralized versions looks like a great way to organize the dependencies in one structure.

One request: would you be able to rebase and combine these commits and force-push as one commit? The release managers like everything to be easy to run git bisect on for debugging purposes when it comes time to branch off, and they would ideally want to have a single commit `swift: 5.4.2 -> 5.5.2` to bisect on. Once that is done, I will give it a run locally over night to check things (last I checked the building and testing on Swift times out on CI) for final approval.
