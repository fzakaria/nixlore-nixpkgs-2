From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] puddletag: 2.0.1 -> 2.1.1
Date: Wed, 09 Mar 2022 01:38:27 +0000
Message-ID: <163331.c1062466339@nixpkgs.nixlore.dev>
In-Reply-To: <163331@nixpkgs.nixlore.dev>
References: <163331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163331#issuecomment-1062466339
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I have a patch locally that I haven't pushed with a different approach.

Instead of using the locked dependencies, we copy out requirements.in (which only has a few hard requirements) to requirements.txt and otherwise pass it the versions we have in nixpkgs. It's been working fine here.
