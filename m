From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prosody: fixes
Date: Sun, 20 Feb 2022 17:09:25 +0000
Message-ID: <159366.c1046281174@nixpkgs.nixlore.dev>
In-Reply-To: <159366@nixpkgs.nixlore.dev>
References: <159366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159366#issuecomment-1046281174
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess [16d0b4a](https://github.com/NixOS/nixpkgs/commit/16d0b4a69f94adb523da8732b231b0d1738bd713) shouldn't have been merged, since the bug it works around was already fixed?

Well no, the fix is still stuck in staging at the moment. I'd been waiting to make a revert PR because I wasn't sure how quickly it was going to run through staging-next but I should go ahead and just do that now.

EDIT: see  #161091
