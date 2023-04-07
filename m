From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger: 3.3.1 -> 3.3.2
Date: Fri, 07 Apr 2023 14:40:23 +0000
Message-ID: <223893.c1500349840@nixpkgs.nixlore.dev>
In-Reply-To: <223893@nixpkgs.nixlore.dev>
References: <223893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223893#issuecomment-1500349840
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like it'd be prudent to keep the pkg here in sync with the flake expression, but that change was done to fix cmake tests in the flake, and they don't seem to be failing here when I re-run the build, so I'll go ahead and merge this for now since it fixes some bugs in the last version.
