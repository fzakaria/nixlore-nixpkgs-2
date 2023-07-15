From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dendrite 0.13.1 - level=panic msg="failed to connect to room server db" error="unable to insert executed migrations: unable to prepare insert statement: database is locked"
Date: Sat, 15 Jul 2023 11:30:18 +0000
Message-ID: <243621.c1636741696@nixpkgs.nixlore.dev>
In-Reply-To: <243621@nixpkgs.nixlore.dev>
References: <243621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243621#issuecomment-1636741696
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for that, it seems like the issue slipped through the test suite, because it starts up an empty dendrite instance.
I'll make a PR to apply the commit provided above.
