From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.frozendict: fix build on non-x86_64 systems
Date: Mon, 27 Dec 2021 11:37:10 +0000
Message-ID: <151753.c1001525134@nixpkgs.nixlore.dev>
In-Reply-To: <151753@nixpkgs.nixlore.dev>
References: <151753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151753#issuecomment-1001525134
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only issue with this is you're pointing at a commit that's not on any branch of the target repo. And none of the commits that made it into the upstream master are quite appropriate as a replacement. Seeing as it's just the removal of a single file, do you think it might be better to replace it with a `postPatch` `rm` command?
