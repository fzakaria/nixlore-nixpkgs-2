From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] key: 2.6.3 -> 2.10.0
Date: Fri, 21 Jan 2022 16:31:28 +0000
Message-ID: <155897.c1018667325@nixpkgs.nixlore.dev>
In-Reply-To: <155897@nixpkgs.nixlore.dev>
References: <155897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155897#issuecomment-1018667325
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for doing this! I had given up on updating this package to the new gradle build...

Yeah, I only managed to do it because there were already a few gradle-built packages in nixpkgs..

> Since the darwin failure is new, could you try to fix it or report it upstream and/or add meta.broken = stdenv.isDarwin?

Another option would be to skip the 2 failing tests (they don't appear to be critical to the core functionality). I'll report the issue to the mailing list too.

Edit: I also added a desktop item in the latest commit :)
