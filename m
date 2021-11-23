From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netatalk is broken on staging-next
Date: Tue, 23 Nov 2021 04:55:40 +0000
Message-ID: <147022.c976168655@nixpkgs.nixlore.dev>
In-Reply-To: <147022@nixpkgs.nixlore.dev>
References: <147022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147022#issuecomment-976168655
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 2 minutes of looking at this:
 - it compiles with python3
 - the program `afpstats` isn't being patched to get the appropriate python interpreter and dependencies

Any objection to not installing `afpstats`? I've never used it, and it seems to only be used for stats.
