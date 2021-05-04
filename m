From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnixxml: fix build, enable tests, fix cross-compile
Date: Tue, 04 May 2021 17:32:30 +0000
Message-ID: <121533.c832116790@nixpkgs.nixlore.dev>
In-Reply-To: <121533@nixpkgs.nixlore.dev>
References: <121533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121533#issuecomment-832116790
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated this to just run the bootstrap commands for linking the README, the autoreconfHook should do the rest now.

I also found out that the nixexpr2xml was referring to the /bin/bash shebang, so that's fixed now too. (Somehow I didn't get patchShebangs working, I still don't get how I should use that fully or why it sometimes doesn't seem to work. Just running it against either the output or the source didn't do anything.)

'Simply fixing a build failure' is not that simple anymore :p
